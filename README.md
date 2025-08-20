# EatOrToss API

A FastAPI-based application for food safety prediction and recommendations.

## Project Structure

```
│── app/
│   ├── main.py        # FastAPI entrypoint
│   ├── routers/       # API route handlers
│   └── models/        # ML models and data schemas
│── requirements.txt    # Python dependencies
```

## Setup

1. Create a virtual environment:
```bash
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
```

2. Install dependencies:
```bash
pip install -r requirements.txt
```

3. Run the application:
```bash
cd app
python main.py
```

Or using uvicorn directly:
```bash
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

## SSH Server Configuration

For running on an SSH server:

1. **Default Port**: The app runs on port 8000 by default
2. **Firewall Setup**: Ensure your port is open:
```bash
# Ubuntu/Debian
sudo ufw allow 8000

# CentOS/RHEL
sudo firewall-cmd --permanent --add-port=8000/tcp
sudo firewall-cmd --reload
```

3. **Access from outside**: Your API will be accessible at:
   ```
   http://YOUR_SERVER_IP:8000
   ```

## API Endpoints

- `GET /` - Root endpoint with API information
- `GET /health` - Health check endpoint
- `GET /docs` - Interactive API documentation (Swagger UI)
- `GET /redoc` - Alternative API documentation (ReDoc)

### Prediction Endpoints

- `POST /api/v1/predict` - Upload image for food freshness prediction
- `GET /api/v1/predict/health` - Health check for prediction service
- `GET /api/v1/predict/model-status` - Get current model status and information
- `POST /api/v1/predict/reload-model` - Reload ML model (for updates)

## Development

The project is structured to easily add new endpoints in the `routers/` directory and ML models in the `models/` directory. The main FastAPI application is configured with CORS middleware and basic error handling.

## Model Management

The app includes a `ModelManager` class that provides:

- **Placeholder Mode**: Currently returns dummy predictions for MVP development
- **Future ML Integration**: Ready to load real models (PyTorch, scikit-learn, pickle, joblib)
- **Model Status Monitoring**: Check model loading status and information
- **Hot Reloading**: Reload models without restarting the server
- **Error Handling**: Graceful fallbacks when models fail

### Adding Real ML Models

1. **Train your model** and save it in supported format (`.pth`, `.pkl`, `.joblib`)
2. **Place model file** in the `models/` directory
3. **Update model path** in the prediction endpoint or use the reload endpoint
4. **Implement preprocessing** in `_preprocess_image()` method
5. **Implement inference** in `_model_inference()` method
