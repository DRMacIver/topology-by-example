# Mechanical study opportunities

After [a study update](study-update.md), generate a ranked report without new
construction search, candidate enumeration or Lean compilation:

```sh
uv run tools/study_opportunities.py \
  --run-dir work/study-update/current \
  --output work/study-opportunities.json
```

The command prints compact counts and timings. The JSON file contains property
strata, exact target rows, hypothetical fact bundles and possible obstruction
statements. Current input and artifact hashes are checked first; stale or
tampered runs fail explicitly. A running update holds a conflicting lock, so
the reporter cannot read a partially updated checkpoint.

## What the report means

| Record | Meaning |
| --- | --- |
| `strata` | Candidate, witnessed and remaining counts for each signed property, with remaining row IDs. |
| `facts` | Exact missing assertions about a normalized recipe, including sign and assumption context. |
| `bundles` | All missing study assertions needed for one recipe to realize one target row. Every assertion must be proved. |
| `obstructions` | Minimal combinations with no currently supplied witness; includes the clause that would exclude them **if proved**. |
| `navigation_groups` | Related ground facts grouped by outer operator and property, without claiming a universal transfer theorem. |
| `recipe_alternatives` | Incompatible hypothetical completions of one recipe; at most one can be its actual full row. |

`potential_row_union` counts distinct alternative targets. It is neither a
forecast of simultaneous gains nor a checked outcome. `one_fact_row_union`
restricts this count to recipes missing one study coordinate. A fact's
`sufficient_alone_row_ids` distinguish those cases from its participation in
larger bundles. These direct-coordinate bundles need not be minimal independent
lemma sets: a general theorem could establish several assertions at once.

The consistency filter includes every known property of the result, including
properties outside the study, and its established side conditions. It checks
canonical implication clauses. It does not encode every joint operator-transfer
constraint and cannot prove realizability. All suggested facts, bundles and
obstructions remain hypothetical. The report always records zero newly checked
patterns, and source-assisted claims are not used as premises.

The minimal frontier uses all current complete and partial witnesses. Unknown
coordinates support neither sign. It describes absence from the supplied
witnesses, not absence from topology or the literature.

## Select work without losing the global context

```sh
uv run tools/study_opportunities.py \
  --run-dir work/study-update/current --query metrizable \
  --output work/metric-opportunities.json
```

`--query` accepts a comma-separated conjunction such as
`connected,~path-connected`. It selects remaining target rows; frontier minimality
and the main stratum counts remain global. Each stratum also has a selected-row
count. This lets a small residual stratum guide work without mistaking it for
the entire study.

The default reports the first 50 entries in each ranked list, missing-fact
bundles of at most three coordinates, and minimal combinations through size
three. Counts and unions are calculated before display truncation; `omitted`
records the hidden entries. `--top`, `--max-missing-facts` and `--frontier-size`
control these bounds. Larger fact bundles can produce many alternative tasks.

Every task has a stable statement ID and `reproduce_argv`, an exact command for
selecting it with `--task`. This selection ignores the display limit but retains
the same query and computation bounds. Ground statements identify the recipe,
property, sign and assumptions; generic theorem hypotheses must still be
specified and independently checked before formalisation.

Use the report to choose a coherent theorem or construction package, then run the
study update to propagate accepted results. Prove new assertions in Lean before
recording them canonically. Keep verified row gains separate from the potential
coverage that motivated the work.
