Generate the input with `uv run python -m topology_by_example.enumerate --properties P28,P27,P26,P18,P53,P3,P16,P17,P19,P20,P23 --format json -o merge.json`.
Then `python3 closure.py merge.json zfc_base_rows.csv` (should report 86 generated; missing = the two Nyikos rows) and `python3 base.py merge.json 10100100110 10100100111` (should list the 18 rows of `zfc_base_rows.csv`).
