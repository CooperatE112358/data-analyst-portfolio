from typing import Any, Optional

import pandas as pd
import psycopg2


class Database:
    def __init__(
        self,
        host: Optional[str] = None,
        port: Optional[int] = None,
        dbname: Optional[str] = None,
        user: Optional[str] = None,
        password: Optional[str] = None,
    ):
        # 設定連線參數（若未指定則使用預設值）
        self.host = host or "localhost"
        self.port = port or 5433
        self.dbname = dbname or "portfolio"
        self.user = user or "admin"
        self.password = password or "password"

        # 建立資料庫連線
        self.conn = psycopg2.connect(
            host=self.host,
            port=self.port,
            dbname=self.dbname,
            user=self.user,
            password=self.password,
        )

    def query_df(
        self, query: str, params: Optional[tuple[Any, ...]] = None
    ) -> pd.DataFrame:
        # 執行 SELECT 查詢並回傳 DataFrame
        with self.conn.cursor() as cur:
            cur.execute(query, params)
            rows = cur.fetchall()
            col_names = [desc[0] for desc in cur.description]
        return pd.DataFrame(rows, columns=col_names)

    def execute(self, query: str, params: Optional[tuple[Any, ...]] = None) -> None:
        # 執行 INSERT/UPDATE/DELETE 查詢
        with self.conn.cursor() as cur:
            cur.execute(query, params)
            self.conn.commit()

    def close(self) -> None:
        self.conn.close()


# if __name__ == "__main__":
#     # 簡單測試
#     db = Database()
#     df = db.query_df("SELECT * FROM raw.predictive_maintenance LIMIT 5;")
#     print(df.head())
#     db.close()
