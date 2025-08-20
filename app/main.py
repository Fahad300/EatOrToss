from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.routers import predict
from app.models import initialize_models

# Initialize FastAPI app
app = FastAPI(
    title="EatOrToss API",
    description="API for food safety prediction and recommendations",
    version="1.0.0"
)

# Configure CORS middleware
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # Configure this appropriately for production
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Include routers
app.include_router(predict.router, prefix="/api/v1", tags=["prediction"])

# Initialize models on startup


@app.on_event("startup")
async def startup_event():
    """Initialize models and dependencies on startup"""
    print("🚀 Starting EatOrToss API...")
    initialize_models()


@app.get("/")
async def root():
    """Root endpoint returning API information"""
    return {
        "message": "Welcome to EatOrToss API",
        "version": "1.0.0",
        "status": "running"
    }


@app.get("/health")
async def health_check():
    """Health check endpoint for monitoring"""
    return {"status": "healthy"}

if __name__ == "__main__":
    import uvicorn
    print("Starting EatOrToss API server...")
    print("Server will be available at: http://0.0.0.0:8000")
    print("API docs: http://0.0.0.0:8000/docs")
    uvicorn.run(app, host="0.0.0.0", port=8000)
