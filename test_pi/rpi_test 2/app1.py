from fastapi import FastAPI
from fastapi.staticfiles import StaticFiles
import uvicorn

app = FastAPI()

# Serve current directory (all html + assets)
app.mount("/", StaticFiles(directory=".", html=True), name="static")

if __name__ == "__main__":
    uvicorn.run("app1:app", host="0.0.0.0", port=8000, reload=True)
# To run the app, use the command: