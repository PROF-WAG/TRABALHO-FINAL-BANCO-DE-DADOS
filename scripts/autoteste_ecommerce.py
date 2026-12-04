!pip install mysql-connector-python

import mysql.connector

def executar_autoteste():
    print("=" * 80)
    print("🔍 INICIANDO AUTOTESTE ESTRUTURAL E DE INTEGRIDADE DO BANCO DE DADOS")
    print("=" * 80)
    
    db_host = input("Host do Servidor: ")
    db_user = input("Usuário: ")
    db_password = input("Senha: ")
    db_name = input("Nome do Banco: ")
    
    db_config = {
        'host': db_host,
        'user': db_user,
        'password': db_password,
        'database': db_name
    }
    
    try:
        conn = mysql.connector.connect(**db_config)
        cursor = conn.cursor(dictionary=True)
        
        print("\n▶ PASSO A: VERIFICAÇÃO DE TABELAS EXISTENTES")
        cursor.execute("SHOW TABLES")
        tabelas = [list(row.values())[0] for row in cursor.fetchall()]
        
        if not tabelas:
            print("❌ ERRO: Nenhuma tabela encontrada no banco de dados.")
            return
            
        print(f"✅ Tabelas detectadas ({len(tabelas)}): {', '.join(tabelas)}\n")
        
        print("▶ PASSO B: VERIFICAÇÃO DE RELACIONAMENTOS FÍSICOS")
        query_fks = """
            SELECT TABLE_NAME, COLUMN_NAME, REFERENCED_TABLE_NAME, REFERENCED_COLUMN_NAME
            FROM information_schema.KEY_COLUMN_USAGE
            WHERE TABLE_SCHEMA = %s AND REFERENCED_TABLE_NAME IS NOT NULL;
        """
        cursor.execute(query_fks, (db_config['database'],))
        fks = cursor.fetchall()
        
        if not fks:
            print("⚠️ ALERTA CRÍTICO: Nenhuma Foreign Key foi detectada.")
        else:
            print(f"✅ {len(fks)} relacionamento(s) referencial(is) detectado(s):")
            for fk in fks:
                print(f"   - Tabela '{fk['TABLE_NAME']}' (Coluna: {fk['COLUMN_NAME']}) -> Referencia '{fk['REFERENCED_TABLE_NAME']}' (Coluna: {fk['REFERENCED_COLUMN_NAME']})")
            print()
            
        print("▶ PASSO C: VERIFICAÇÃO DE REGISTROS ÓRFÃOS")
        if fks:
            orfaos_encontrados = False
            for fk in fks:
                tabela_filha = fk['TABLE_NAME']
                coluna_filha = fk['COLUMN_NAME']
                tabela_pai = fk['REFERENCED_TABLE_NAME']
                coluna_pai = fk['REFERENCED_COLUMN_NAME']
                
                query_orfaos = f"""
                    SELECT COUNT(*) as orfaos
                    FROM {tabela_filha} filha
                    LEFT JOIN {tabela_pai} pai ON filha.{coluna_filha} = pai.{coluna_pai}
                    WHERE filha.{coluna_filha} IS NOT NULL AND pai.{coluna_pai} IS NULL
                """
                cursor.execute(query_orfaos)
                res = cursor.fetchone()
                
                if res['orfaos'] > 0:
                    orfaos_encontrados = True
                    print(f"❌ ERRO: {res['orfaos']} registro(s) órfão(s) na tabela '{tabela_filha}'.")
                    
            if not orfaos_encontrados:
                print("✅ Nenhum registro órfão detectado. Base íntegra!\n")
                
        print("=" * 80)
        print("🎯 AUTOTESTE CONCLUÍDO COM SUCESSO.")
        print("=" * 80)
        
    except mysql.connector.Error as err:
        print(f"\n❌ [ERRO DE CONEXÃO/SQL]: {err}")
    except Exception as e:
        print(f"\n❌ [ERRO INTERNO]: {str(e)}")
    finally:
        if 'conn' in locals() and conn.is_connected():
            cursor.close()
            conn.close()

if __name__ == "__main__":
    executar_autoteste()
