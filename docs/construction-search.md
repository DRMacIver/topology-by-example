# Finding a space with specified properties

`python -m topology_by_example.construct` searches the recorded spaces and
unary/binary construction rules for a partial or complete assignment. It shares
one construction search across a batch of queries and can save progress between
commands. No Lean build or site generation runs during search.

```sh
uv run python -m topology_by_example.construct \
  --query 'connected,~path-connected' \
  --query 'metrizable,~t2' \
  --cache work/construction-search.json
```

A property without a prefix is required true; `~` requires false. Unmentioned
properties are unrestricted. A missing fact is never treated as false. Property
IDs are the canonical identifiers in `content/properties/`. Inconsistent
assignments, such as `connected,~connected`, receive a refutation.

## Results

Output is JSON. Each query has one of four statuses:

- `witness`: a recipe, requested property derivations and a trace of its component
  rows. The recipe is replayed through the ordinary evaluator before returning.
- `refuted`: a SAT unsatisfiable core, with the query literals, canonical theorem
  identifiers and actual clauses that contradict the assignment. The core is
  not guaranteed minimal.
- `construction_exhausted`: the finite abstract construction calculus has closed
  and no retained state establishes the requested facts. This is **not** a proof
  that no topological space has those properties, or even that no recipe's actual
  space has them: the recorded transfer rules may be incomplete.
- `search_incomplete`: the search still has work. The report says which budget
  stopped it; an unanswered bounded search is not exhaustion.

Unanswered queries include `near_misses` with missing literals and no known
conflicting requested facts. `conflicting_recipes` are reported separately.
`missing_fact_opportunities` groups the returned near misses by outer operator
and missing literal, showing the query indices they could help. This is a
research shortlist, not a claim that those missing facts are true. It is limited
to the `--near` results returned per query and counts queries, not unique full
study rows unless those are what the caller supplied.

All evidence uses recorded `lean` verification statuses. The search removes
lower-status facts before deduction, rather than letting them affect pruning.
It does not invoke Lean's kernel or issue a new checked certificate. Use the
existing study witness/certificate tools to incorporate selected recipes into
a published classification. Current external-theorem publication support remains
separate work; this tool does not silently add trusted premises.

## Batches, budgets and continuation

`--queries FILE` reads a JSON list of query strings. It may be combined with
repeated `--query` arguments. Use `--output FILE` to save a report.

```sh
uv run python -m topology_by_example.construct \
  --queries work/queries.json --seconds 30 --max-evaluations 100000 \
  --max-states 10000 --cache work/construction-search.json \
  --output work/construction-results.json
```

Defaults are ten seconds of expansion, 100,000 transition evaluations and
20,000 retained states. Loading, cache replay and reporting are outside the
expansion-time budget. All canonical seeds are loaded even if they exceed the
state cap; in that case increase the cap to expand. A transition already in
progress finishes before the time limit is checked. Budgets are per invocation,
except the state limit applies to the total retained database. The reported
`evaluations` is cumulative. `--seconds 0` performs lookup without expansion.

By default, search stops when every query has a witness or refutation. Use
`--saturate` to continue within the budgets, building a reusable database for
future questions. Repeating the command with the same cache resumes its agenda;
queries can change freely. Ctrl-C saves the current state when `--cache` is set.
Use separate cache files for concurrent processes; there is no multiwriter lock.

`--recipe 'product(space-a,space-b)'` adds an explicitly supplied seed. Names,
arities and transitive requirements are checked before accepting it. Existing
named constructions are already seeds. `--operators product,sum` restricts
further expansion to those operators; `--operators ''` searches seeds only.
This restriction does not remove named spaces originally built using other
operators. Omitted `--operators` selects all recorded non-stub unary/binary
operators. Operators not yet registered in `content/` cannot be searched.

`--assume ch` fixes an explicit axiom context; repeat the option for multiple
literals. The report includes the context and its recorded implications.
Unknown or contradictory axiom literals are rejected. These are deductions
*under* the assumptions, not a claim of their joint consistency. Conditional
seeds are omitted in an unconditional run. Different contexts/operator sets
must use separate caches.

## What the cache establishes

States include every recorded property, not just the query's coordinates, and
all established side conditions. Only exactly equal full states are merged;
a hidden property useful to a later construction is therefore retained.
Ordered binary applications, including repeated arguments, are explored fairly.
Finite states guarantee theoretical termination without caps, not practical
completion for a large library. The first representative need not give the
shortest possible recipe; witnesses are selected by size among retained matches.

Cache files are JSON, with a corruption checksum and fingerprints of content,
Python implementation and the available Lean pin. Restoring re-evaluates stored
recipes and compares their states. A stale cache fails explicitly. `--refresh`
replays still-valid saved recipes against changed content, includes current
canonical seeds, and restarts the transition agenda. Invalid old recipes are
reported as skipped. It never reuses a stale saturation claim.

A restored cursor is not a closure certificate: before reporting exhaustion,
the tool replays the transition agenda under the normal expansion budgets.
That additional work is unnecessary for a witness lookup. Very small budgets
may require a larger uninterrupted run to validate exhaustion. No cache or SAT
core is presented as a Lean proof.
