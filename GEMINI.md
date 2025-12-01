# GEMINI.MD: AI Collaboration Guide

This document provides essential context for AI models interacting with this project. Adhering to these guidelines will ensure consistency and maintain code quality.

## 1. Project Overview & Purpose

*   **Primary Goal**: To build an automated system that periodically checks a Gmail inbox, uses Google Gemini to identify "Important" emails (filtering out marketing/spam), and sends push notifications to a mobile app.
*   **Business Domain**: Personal Productivity / Automation.

## 2. Core Technologies & Stack

*   **Languages**: Python 3.11+ (Backend), Dart (Mobile).
*   **Frameworks & Runtimes**: 
    *   Backend: Google Cloud Run Jobs (Python).
    *   Mobile: Flutter.
*   **Databases**: Google Cloud Firestore (NoSQL) for state management.
*   **Key Libraries/Dependencies**:
    *   Python: `google-api-python-client` (Gmail), `google-generativeai` (Gemini), `firebase-admin` (FCM).
    *   Dart: `firebase_messaging`, `url_launcher`.
*   **Package Manager(s)**: `uv` (Python), `flutter pub` (Dart).

## 3. Architectural Patterns

*   **Overall Architecture**: Serverless Batch Processing + Mobile Client.
    *   **Backend**: A stateless job runs periodically (e.g., hourly) on Cloud Run. It fetches data, processes it, and triggers side effects (notifications).
    *   **Mobile**: A lightweight client that acts as a receiver for notifications.
*   **Directory Structure Philosophy**:
    *   `/backend`: Contains the Python Cloud Run Job code.
    *   `/mobile`: Contains the Flutter application code.
    *   `/infra`: (Optional) Terraform or scripts for GCP setup.

## 4. Coding Conventions & Style Guide

*   **Formatting**:
    *   Python: PEP 8.
    *   Dart: Standard Dart style (`dart format`).
*   **Naming Conventions**:
    *   Python: `snake_case` for variables/functions, `PascalCase` for classes.
    *   Dart: `camelCase` for variables/functions, `PascalCase` for classes.
*   **Error Handling**:
    *   Backend: Robust error logging to Cloud Logging. Failures in processing one email should not stop the job (unless critical).

## 5. Key Files & Entrypoints

*   **Main Entrypoint(s)**:
    *   Backend: `backend/main.py`.
    *   Mobile: `mobile/lib/main.dart`.
*   **Configuration**: Environment variables for GCP Project ID, API Keys, and Firebase credentials.

## 6. Development & Testing Workflow

*   **Local Development Environment**:
    *   Backend: Run `python main.py` locally with `GOOGLE_APPLICATION_CREDENTIALS` set.
    *   Mobile: `flutter run` on an emulator or physical device.
*   **Testing**:
    *   Backend: `pytest`.
    *   Mobile: `flutter test`.

## 7. Specific Instructions for AI Collaboration

*   **Security**: Never hardcode API keys or credentials. Use environment variables or Secret Manager.
*   **Gemini Prompts**: When modifying the classification logic, ensure the prompt is robust and handles edge cases (e.g., newsletters that look like personal emails).
