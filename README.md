# Check a percentage field

**Aquarium exhibits** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3105) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#check-a-percentage-field)

**Can a display be more than full?** The exhibit dashboard accepts a percentage between zero and one hundred. A typo could stretch its chart and hide useful differences.

Draw a ruler with a start and an end. Values outside either end deserve a second look.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-check-a-percentage-field.git
cd example-check-a-percentage-field
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | filled |
| --- | --- |
| Coral | 82 |
| Reef | 105 |
| Kelp | 0 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.tanks` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, filled
FROM unishop.tanks
ORDER BY filled;
```

Zero for Kelp is low, but it fits the scale. Look at the number beside Reef.

### 2. Answer the question

```sql
SELECT id, filled
FROM unishop.tanks
WHERE filled < 0 OR filled > 100;
```

Ask for either side of the allowed range. One hundred and five comes back for review.

```json
[
  {
    "id": "Reef",
    "filled": 105
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

Try one hundred exactly. Keep a valid boundary and flag an impossible entry without changing the original.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
