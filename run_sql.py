import sqlite3
import os
import sys

DB_FILE = 'swiggy.db'
SCHEMA_FILE = 'schema/create_tables.sql'
DATA_FILE = 'schema/insert_data.sql'

def init_db():
    print("Initializing database...")
    try:
        if os.path.exists(DB_FILE):
            os.remove(DB_FILE)
        
        conn = sqlite3.connect(DB_FILE)
        cursor = conn.cursor()
        
        # Read and execute schema
        with open(SCHEMA_FILE, 'r') as f:
            schema = f.read()
            # Minor compatibility adjustment if needed
            # (SQLite handles standard SQL types well)
            cursor.executescript(schema)
        
        # Read and execute data
        with open(DATA_FILE, 'r') as f:
            data = f.read()
            cursor.executescript(data)
        
        conn.commit()
        conn.close()
        print("Done! Database initialized in swiggy.db")
    except Exception as e:
        print(f"Error during initialization: {e}")
        sys.exit(1)

def repl():
    if not os.path.exists(DB_FILE):
        init_db()
        
    conn = sqlite3.connect(DB_FILE)
    print("\n" + "="*30)
    print("   Swiggy SQL Terminal")
    print("="*30)
    print("Enter your SQL queries below.")
    print("Commands: 'exit' to quit, 'init' to reset database.")
    
    while True:
        try:
            user_input = input("sql> ").strip()
            if not user_input:
                continue
            
            if user_input.lower() in ('exit', 'quit'):
                break
            
            if user_input.lower() == 'init':
                conn.close()
                init_db()
                conn = sqlite3.connect(DB_FILE)
                continue

            # Ensure query ends with semicolon
            if not user_input.endswith(';'):
                user_input += ';'
            
            cursor = conn.execute(user_input)
            
            if cursor.description:
                # It's a query that returns data
                headers = [d[0] for d in cursor.description]
                rows = cursor.fetchall()
                
                # Simple table formatting
                if not rows:
                    print("No results found.")
                else:
                    # Calculate column widths
                    widths = [len(h) for h in headers]
                    for row in rows:
                        for i, val in enumerate(row):
                            widths[i] = max(widths[i], len(str(val)))
                    
                    header_line = " | ".join(h.ljust(widths[i]) for i, h in enumerate(headers))
                    print("-" * len(header_line))
                    print(header_line)
                    print("-" * len(header_line))
                    for row in rows:
                        print(" | ".join(str(val).ljust(widths[i]) for i, val in enumerate(row)))
                    print("-" * len(header_line))
                    print(f"({len(rows)} rows)")
            else:
                # It's an INSERT/UPDATE/DELETE/CREATE
                conn.commit()
                print("Command executed successfully.")
                
        except sqlite3.Error as e:
            print(f"SQL Error: {e}")
        except KeyboardInterrupt:
            print("\nExiting...")
            break
        except EOFError:
            break
            
    conn.close()

if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == '--init':
        init_db()
    else:
        repl()
