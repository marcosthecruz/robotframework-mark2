# variables/env.py

def get_variables(environment="dev"):
    common = {
        "TIMEOUT": "10s",
    }
    envs = {
        "dev": {"BASE_URL": "https://www.saucedemo.com"}, 
        "qa":  {"BASE_URL": "https://reqres.in"},
        "prod": {"BASE_URL": "https://github.com/saucelabs/sample-app-mobile"},
    }
    return {**common, **envs.get(environment, envs["dev"])}
