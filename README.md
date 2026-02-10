# DataScientest-Groupe1-MYN - Shopin Automation

This repository contains automated acceptance tests for the Shopin e-commerce application using Robot Framework and the Page Object Model pattern.

## Prerequisites

- Python 3.x
- Robot Framework
- SeleniumLibrary
- WebDrivers (e.g., ChromeDriver)

## Installation

Clone the repository
Create venv : python -m venv venv
Activate venv : venv\Scripts\Activate.ps1 (for windows)
Install the required dependencies:

```bash
pip install -r requirements.txt

```

## Project Structure

- `tests/`: Test suites (e.g., `epic02_orders.robot`).
- `pages/`: Page Object resources (Product, Cart, Checkout).
- `resources/`: Common settings and keywords.

## Running Tests

```bash
robot tests/
```
