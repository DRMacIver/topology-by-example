# Signed triples in Lean

The applications in [clopen cones](../universe-principles/clopen-cones.md)
and [signed triples](../universe-principles/signed-triples.md) are now checked
in Lean. The [joint records](../universe-theorems.yaml) specify a single
existence theorem for each set of signs. The [regression tests](../../../tests/test_universe_rows.py)
check the old conjunctions against those records.

The [blocks](parcels/blocks.md) and [Canjar](parcels/canjar.md)
arguments supply the four covered-node models. The [ground models](parcels/ground.md)
and [filters](parcels/filters.md) give five extensions with splitting columns.
The [tower arguments](parcels/towers.md) give two with large tower families.
The [audit](../universe-implications.md) records the resulting counts.

For the identifiers in the earlier notes, `martin-aleph3-V` and
`nsv-martin-aleph3-V` correspond to the signs proved by
`Tall.exists_martin_columns` and `Tall.exists_martin_columns_nsv`.
The latter starts after the first two steps of Model 6b.
`canjar-qset-tree-by-tree-notree` corresponds to
`CanjarQSet.exists_ctm_coveredNodes_qset_largeSplitting`.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
