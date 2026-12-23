# SchoolSafe AI

A Flask web app that checks images and videos for abnormal activity. A convolutional neural network (CNN) classifies each frame, and the app shows which frames were flagged and when.

Final-year B.Tech team project (AI & Data Science).

## What it does

- Sign up and log in, with a private history of past checks
- Check an image and get a class and confidence score
- Check a video: every 10th frame is classified, and the video is marked abnormal when more than half of those frames are
- See flagged segments with start and end times, plus a siren that sounds when abnormal activity is found

Classes: Abuse, Assault, Burglary, Explosion, Fighting, Shooting, Shoplifting, Stealing and Normal.

## Model

| | |
|---|---|
| Input | 48×48 greyscale frame |
| Network | 4 convolution blocks (128, 256, 512, 512 filters), then dense layers of 512 and 256 |
| Parameters | 4,232,713 |
| Data | 87,140 UCF-Crime frames: 69,712 for training, 17,428 for validation |
| Training | 5 epochs, Adam |

### Results

| Model | Validation accuracy | Macro F1 |
|---|---|---|
| CNN | 98.19% | 0.982 |
| MLP baseline | 75.63% | 0.76 |

**Read these numbers with care.** The validation set is a random split of frames. Frames from the same video can be in both training and validation, which usually makes the score look better than it would be on new videos. The official UCF-Crime test split (100,541 frames for these classes) has not been scored yet. The notebook has a cell ready for it.

## Run it on your computer

### 1. What you need

- **Python 3.12** (3.10 and 3.11 should also work, 3.13 and newer will not). Get it from [python.org](https://www.python.org/downloads/). On Windows, tick **Add python.exe to PATH** during setup.
- **About 3 GB of free disk space**, mostly for TensorFlow.
- **An internet connection**, for setup and for the page styling.
- **FFmpeg** (recommended). Without it, videos are still analysed, but some may not play in the browser.

| System | Install FFmpeg |
|---|---|
| Windows | `winget install Gyan.FFmpeg` |
| macOS | `brew install ffmpeg` |
| Ubuntu / Debian | `sudo apt install ffmpeg` |

Close and reopen your terminal after installing Python or FFmpeg.

### 2. Get the code

```
git clone https://github.com/Navnaath/SchoolSafe-AI.git
cd SchoolSafe-AI
```

No Git? Click **Code**, then **Download ZIP** on the GitHub page, and unzip it. The trained model is included, so you don't need to train anything.

### 3. Start the app

**Windows, the easy way:** double-click `run.bat`. The first run installs everything and can take several minutes. Later runs start straight away.

**Windows, step by step:**

```
python -m venv .venv
.venv\Scripts\python -m pip install -r requirements.txt
.venv\Scripts\python app.py
```

**macOS or Linux:**

```
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
.venv/bin/python app.py
```

Wait for `Running on http://127.0.0.1:5000`, then open <http://127.0.0.1:5000> in your browser. Press `Ctrl+C` in the terminal to stop the app.

## Use the app

1. Click **Get Started** and create an account. It is saved only on your computer.
2. Log in. You will see the dashboard.
3. Choose image or video detection and upload a file.
   - Images: PNG, JPG, JPEG, GIF or BMP
   - Videos: MP4, AVI, MOV, MKV, FLV or WMV
   - Largest file: 500 MB. Long videos take longer.
4. Read the result:
   - **Normal** or **Anomaly Detected**, with the type of incident
   - For videos, the times of each flagged segment and the first 20 frames checked
   - A siren that sounds when abnormal activity is found. If your browser blocks it, click **Play Alert Sound**.
5. Open **History** to see your past checks.

The model learned from CCTV footage, so it works best on similar clips. Phone videos, screenshots or drawings can give wrong results. To try it on suitable footage, download clips from the [UCF-Crime dataset](https://www.crcv.ucf.edu/projects/real-world/).

## Fix common problems

| Problem | What to do |
|---|---|
| `python` is not recognised | Reinstall Python with **Add python.exe to PATH** ticked, then reopen the terminal |
| `No matching distribution found for tensorflow` | Your Python version isn't supported. Use 64-bit Python 3.12 |
| Install fails with a "path too long" or "No such file" error on Windows | Move the project to a short path such as `C:\SchoolSafe-AI` and try again |
| `run.bat` keeps failing | Delete the `.venv` folder and run it again |
| `FFmpeg not found` | Install FFmpeg (step 1) and reopen the terminal. The app still works without it |
| `ImportError: libGL.so.1` on Linux | `sudo apt install libgl1` |
| `Unable to open file` for the model | Start the app from inside the project folder |
| Port 5000 is already in use | Change `port=5000` at the bottom of `app.py`, for example to `5001` |
| Warning about the `LabelEncoder` version | Safe to ignore |
| You want to start again | Stop the app, then delete `anomaly_detection.db` and the files in `upload/` |

### Optional settings

| Setting | Use |
|---|---|
| `SECRET_KEY` | Keeps users logged in when the server restarts |
| `FLASK_DEBUG=1` | Debug mode, for local development only |

## Train the model again

You don't need this to use the app. Open `notebooks/ucf-anomaly-detection.ipynb` on [Kaggle](https://www.kaggle.com/) with a GPU, attach a UCF-Crime dataset that is already split into image frames in `Train` and `Test` folders, and run all cells. If your folders have different names, change the paths in the second cell. Then copy `anomaly_detection_model.h5` and `label_encoder.pkl` into `models/`.

## Project files

```
app.py            routes and login
run.bat           one-click start on Windows
database.py       SQLite users and predictions
model_loader.py   video conversion, preprocessing, prediction
utils.py          uploads and flagged segments
models/           trained CNN and label encoder
notebooks/        training notebook (Kaggle)
templates/        web pages
static/           siren sound
```

## Limits

- It classifies single frames, so it cannot use movement over time.
- UCF-Crime is general CCTV footage, not school footage.
- It works on uploaded files, not live cameras.
- It is a student project and should not be used for real safety decisions.
- Forms have no CSRF protection, so it is not ready for public hosting.

## Dataset and paper

- Dataset: [UCF-Crime](https://www.crcv.ucf.edu/projects/real-world/) (Sultani, Chen and Shah, CVPR 2018). Not included in this repository.
- Paper: https://doi.org/10.36106/ijsr/3016479

## Author

**Navnaath D A**, lead developer: [github.com/Navnaath](https://github.com/Navnaath)

Built as a final-year team project.
