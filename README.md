---

# 🚀 Loan Default Prediction Web App

A modern, interactive web application for predicting loan default risk using a machine learning model. Built with Flask, styled for clarity, and ready for instant deployment on Hugging Face Spaces!

---

## 🌟 Features
- **User-friendly UI:** Clean, responsive form for inputting loan and applicant details
- **Real-time predictions:** Instantly see risk level and probability after submitting
- **Beautiful results:** Color-coded risk display and progress bar for probability
- **Production-ready:** Dockerized and Hugging Face Spaces compatible

---

## 🖼️ Demo
![App Screenshot](https://huggingface.co/datasets/huggingface/documentation-images/resolve/main/spaces/flask-example.png)
*Sample UI — your app will look similar!*

---

## 🏗️ Project Structure
```
project/
├── webapp.py                # Main Flask app
├── requirements.txt         # Python dependencies
├── Dockerfile               # For Hugging Face Spaces deployment
├── .gitignore               # Ignore unnecessary files
├── Prediction_Artifacts/    # ML model, scaler, and feature files
├── templates/
│   └── index.html           # HTML template for the UI
└── myvenv/                  # (Ignored) Local virtual environment
```

---

## 🚦 How It Works
1. **User fills out the form** (age, income, loan details, etc.)
2. **App preprocesses input:**
	- One-hot encodes categoricals
	- Aligns columns to training data
	- Scales features
3. **Model predicts risk:**
	- Outputs "High Risk" or "Low Risk" and probability
4. **Results displayed beautifully** on the same page

---

## 🛠️ Local Development
1. **Clone the repo:**
	```bash
	git clone <your-repo-url>
	cd project
	```
2. **(Recommended) Create and activate a virtual environment:**
	```bash
	python3 -m venv myvenv
	source myvenv/bin/activate
	```
3. **Install dependencies:**
	```bash
	pip install -r requirements.txt
	```
4. **Run the app:**
	```bash
	python webapp.py
	```
5. **Open in your browser:**
	- Go to [http://127.0.0.1:5000](http://127.0.0.1:5000)

---

## 🚀 Deploy on Hugging Face Spaces
1. **Push your code to a public GitHub repo**
2. **Create a new Space** at [Hugging Face Spaces](https://huggingface.co/spaces)
3. **Select "Docker" as the SDK**
4. **Paste your repo URL**
5. **Spaces will build and launch automatically!**
	- Your app will be live at `https://huggingface.co/spaces/<your-username>/<your-space-name>`

---

## 📦 Model Artifacts
- `Prediction_Artifacts/final_model_rf.joblib` — Trained RandomForest model
- `Prediction_Artifacts/scaler.joblib` — Feature scaler
- `Prediction_Artifacts/top_features.joblib` — List of top features
- `Prediction_Artifacts/all_encoded_columns.joblib` — All encoded columns for alignment

*These files are required for predictions. Do not remove them!*

---

## 📝 Customization
- **Change the UI:** Edit `templates/index.html`
- **Update the model:** Replace files in `Prediction_Artifacts/`
- **Add features:** Modify `webapp.py` for new logic or fields

---

## ❓ FAQ
- **Q: I get `ImportError: flask not found`?**
  - A: Run `pip install -r requirements.txt` in your environment.
- **Q: App doesn't start on Spaces?**
  - A: Make sure your `Dockerfile` and `requirements.txt` are present and correct.
- **Q: How do I update the model?**
  - A: Replace the files in `Prediction_Artifacts/` and redeploy.

---

## 🤝 Contributing
Pull requests and suggestions are welcome! For major changes, please open an issue first.

---

## 📄 License
This project is licensed under the MIT License.

---

## 💡 Credits
- Built with [Flask](https://flask.palletsprojects.com/)
- Deployed on [Hugging Face Spaces](https://huggingface.co/spaces)
- UI inspired by modern web design best practices
