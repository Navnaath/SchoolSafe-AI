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

## Run it

You need Python 3.11. FFmpeg is recommended: without it, videos are analysed in their original format and may not play in the browser.

```
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
python app.py
```

Open http://127.0.0.1:5000 and create an account. The database is created on first run.

| Setting | Use |
|---|---|
| `SECRET_KEY` | Keeps users logged in when the server restarts |
| `FLASK_DEBUG=1` | Debug mode, for local development only |

## Project files

```
app.py            routes and login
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
