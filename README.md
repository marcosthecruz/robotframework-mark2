# 🚀 Projeto Robot Framework - Exemplo Completo (Web + API + Mobile)

Este projeto é um **framework de automação de testes** usando [Robot Framework](https://robotframework.org/) com suporte a:

- **Web** → usando [Browser library (Playwright)](https://github.com/MarketSquare/robotframework-browser)
- **API** → usando [RequestsLibrary](https://github.com/MarketSquare/robotframework-requests)
- **Mobile** → usando [AppiumLibrary](https://github.com/serhatbolsu/robotframework-appiumlibrary)

O objetivo é demonstrar a estrutura de mercado para automação de testes de ponta a ponta, incluindo **variáveis por ambiente (dev/qa/prod)**, **separação de keywords**, **locators**, e **relatórios automáticos (log.html, report.html)**.

---

## 📂 Estrutura do Projeto

```
rf-demo/
├─ tests/
│  ├─ web/
│  │  └─ login_web.robot
│  ├─ api/
│  │  └─ users_api.robot
│  └─ mobile/
│     └─ sample_mobile.robot
├─ resources/
│  ├─ web/
│  │  ├─ web_keywords.resource
│  │  └─ web_locators.resource
│  ├─ api/
│  │  └─ api_keywords.resource
│  └─ mobile/
│     └─ mobile_keywords.resource
├─ variables/
│  └─ env.py
├─ libs/
│  └─ CustomLib.py
├─ results/           # relatórios de execução
├─ requirements.txt   # dependências do projeto
└─ README.md
```

---

## ⚙️ Instalação

### 1. Clone o repositório

```bash
git clone https://github.com/seu-usuario/rf-demo.git
cd rf-demo
```

### 2. Crie e ative o ambiente virtual

```bash
python -m venv .venv
# Linux/Mac
source .venv/bin/activate
# Windows (PowerShell)
.\.venv\Scriptsctivate
```

### 3. Instale as dependências

```bash
pip install --upgrade pip
pip install -r requirements.txt
```

### 4. Instale navegadores para Browser Library

```bash
rfbrowser init
```

---

## 📦 Dependências (requirements.txt)

```txt
robotframework
robotframework-browser
robotframework-requests
robotframework-appiumlibrary
robotframework-robocop   # opcional: lint e formatador
```

---

## 🌍 Ambientes (`variables/env.py`)

O arquivo `variables/env.py` define variáveis dinâmicas por ambiente:

```python
def get_variables(environment="dev"):
    common = {
        "TIMEOUT": "10s",
    }

    envs = {
        "dev": {
            "BASE_URL": "https://www.saucedemo.com"   # site com login fake
        },
        "qa": {
            "BASE_URL": "https://reqres.in"           # API fake
        },
        "prod": {
            "BASE_URL": "https://www.wikipedia.org"   # site real
        },
    }

    return {**common, **envs.get(environment, envs["dev"])}
```

---

## 🧪 Exemplos de Testes

### Web - Login no SauceDemo (`tests/web/login_web.robot`)

```robot
*** Settings ***
Resource    ../../resources/web/web_keywords.resource
Test Setup  Abrir Navegador E Ir Para A Home

*** Test Cases ***
Login Válido
    [Tags]    web    smoke
    Realizar Login Com Credenciais    standard_user    secret_sauce
```

### API - Usuários do Reqres (`tests/api/users_api.robot`)

```robot
*** Settings ***
Library    RequestsLibrary
Suite Setup    Create Session    api    https://reqres.in

*** Test Cases ***
Listar Usuários
    ${resp}=    GET On Session    api    /api/users?page=2
    Should Be Equal As Integers    ${resp.status_code}    200
```

---

## ▶️ Como Executar

### Executar todos os testes

```bash
robot -d results tests/
```

### Executar ambiente `dev` (SauceDemo - Web)

```bash
robot -d results -V variables/env.py:dev tests/web/login_web.robot
```

### Executar ambiente `qa` (Reqres - API)

```bash
robot -d results -V variables/env.py:qa tests/api/users_api.robot
```

### Executar ambiente `prod` (Wikipedia - Web)

```bash
robot -d results -V variables/env.py:prod tests/web/login_web.robot
```

---

## 📊 Relatórios

Após a execução, os relatórios ficam na pasta `results/`:

- `results/report.html` → visão geral
- `results/log.html` → detalhes passo a passo
- `results/output.xml` → saída em XML (usado em CI/CD)

Para sempre sobrescrever relatórios antigos:

```bash
rm -rf results && robot -d results tests/
```

---

## 🛠️ Qualidade de Código (Lint/Format)

Usamos o **Robocop** para verificar a qualidade dos arquivos `.robot`:

```bash
robocop check .
robocop format .
```

---

## 🚀 Próximos Passos

- Criar cenários **data-driven** com `Test Template`.
- Adicionar execução em **CI/CD** (GitHub Actions ou Jenkins).
- Incluir **mobile** com Appium (Android/iOS).

---

👨‍💻 Autor: **Marcos Cruz**  
📅 Projeto de estudo e prática com Robot Framework + Python
