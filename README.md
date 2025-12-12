# Predictive Maintenance Data Analysis Portfolio

本專案是針對 **預測性維護（Predictive Maintenance）** 進行端到端的資料探索與故障診斷分析。  
使用 **Docker + PostgreSQL** 管理資料，並透過 **Python + Jupyter Notebooks** 執行 EDA、特徵工程、關聯分析以及故障模式深入研究。

該專案完整重現企業中資料工程與資料分析協作的流程：資料匯入 → 清洗 → EDA → 視覺化 → 故障診斷。

---

## Tech Stack

- **語言**: Python 3.x
- **資料庫**: PostgreSQL 16
- **容器化**: Docker & Docker Compose
- **資料處理**: Pandas, NumPy, Psycopg2
- **資料視覺化**: Matplotlib, Seaborn, Plotly

## Project Objective

本專案旨在展示以下專業能力：

- 資料工程能力

  - Database schema 設計

  - SQL 資料匯入流程

  - 使用 Docker 管理資料庫環境

- 資料分析能力

  - 數值/類別特徵分析

  - 故障模式診斷

  - 相關性分析與視覺化

- 工程化能力

  - 模組化 DB 連線（src/database.py）

  - 可重現（reproducible）的分析流程

  - 清楚且專業的專案結構管理

---

`git clone` 此專案後，您需要依照以下步驟建立 Python 環境並啟動 Docker 資料庫服務，才能讓專案正常運作：

### 1. 前置需求

請確保您的電腦已安裝以下軟體：

- **Python 3.x**
- **Docker Desktop** (用於執行 PostgreSQL 資料庫)

### 2. 安裝 Python 相關套件

建議建立一個虛擬環境 (Virtual Environment) 來安裝套件，以避免污染全域環境。

在專案根目錄下的終端機執行：

```bash
# 建立虛擬環境 (Windows)
python -m venv .venv

# 啟動虛擬環境 (Windows PowerShell)
.venv\Scripts\Activate.ps1
# 或 (macOS/Linux)
source .venv/bin/activate

# 安裝 requirements.txt 中的套件
pip install -r requirements.txt
```

### 3. 啟動資料庫服務

此專案使用 Docker Compose 來管理 PostgreSQL 資料庫。根據 docker-compose.yml 的設定，啟動容器時會自動執行 init 資料夾內的 SQL 腳本來建立資料表並匯入 CSV 資料。

在終端機執行：

```bash
docker-compose up -d
```

**這一步會自動完成以下動作：**

1.  下載並啟動 PostgreSQL 16 容器 (Port: 5433)。
2.  執行 01_schema.sql 建立資料表結構。
3.  執行 02_load_raw.sql 將 [`data/raw/Predictive Maintenance Dataset.csv`](data/raw/Predictive Maintenance Dataset.csv) 的資料匯入資料庫。

### 4. 驗證與開始使用

完成上述步驟後，您可以嘗試執行分析筆記本：

- **執行 Jupyter Notebooks**:
  開啟 01_data_overview.ipynb 並執行儲存格。如果能成功連線資料庫並顯示資料，代表環境設定成功。
