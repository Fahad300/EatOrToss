from fastapi import APIRouter, File, UploadFile, HTTPException
from fastapi.responses import JSONResponse
import io
from PIL import Image
from app.models import model_manager

router = APIRouter()


@router.post("/predict")
async def predict_freshness(image: UploadFile = File(...)):
    """
    Predict food freshness from uploaded image

    Args:
        image: Image file to analyze

    Returns:
        JSON with prediction results
    """
    # Validate file type
    if not image.content_type.startswith("image/"):
        raise HTTPException(status_code=400, detail="File must be an image")

    try:
        # Read and validate image
        image_data = await image.read()
        img = Image.open(io.BytesIO(image_data))

        # Get image info
        width, height = img.size
        format_type = img.format

        # Use model manager for prediction
        prediction_result = model_manager.predict(img)
        
        # Add image info to the result
        prediction_result["image_info"] = {
            "width": width,
            "height": height,
            "format": format_type,
            "file_size_bytes": len(image_data)
        }
        
        return JSONResponse(prediction_result)

    except Exception as e:
        raise HTTPException(
            status_code=500, detail=f"Error processing image: {str(e)}")


@router.get("/predict/health")
async def predict_health():
    """Health check for prediction service"""
    return {"status": "healthy", "service": "food_freshness_predictor"}

@router.get("/predict/model-status")
async def get_model_status():
    """Get current model status and information"""
    return model_manager.get_model_status()

@router.post("/predict/reload-model")
async def reload_model(model_path: str = None):
    """Reload the ML model (for model updates)"""
    success = model_manager.reload_model(model_path)
    return {
        "success": success,
        "message": "Model reloaded successfully" if success else "Failed to reload model",
        "model_status": model_manager.get_model_status()
    }
