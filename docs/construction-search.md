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

Output is JSON by default. `--format text` requests a compact human summary;
keep the JSON report when you need complete derivations and diagnostics.
`--progress` writes JSON phase and progress records to stderr, separately from
the result on stdout or in `--output`. Each query has one of four statuses:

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

Search evidence uses recorded `lean` verification statuses. The search removes
lower-status facts before deduction, rather than letting them affect pruning.
It does not invoke Lean's kernel. The proof export below generates a file for
separate compilation; the existing study certificate tools incorporate selected
recipes into a published classification. Current external-theorem publication
support remains separate work; this tool does not silently add trusted premises.

## Exporting Lean proofs

Add `--lean-output FILE` to automatically reconstruct every returned witness as
Lean proofs of its requested properties and of the existence of a topological
space with those properties. Queries may request different property lists:

```sh
uv run python -m topology_by_example.construct \
  --query 'connected,~path-connected' --query 'metrizable,separable' \
  --cache work/construction-search.json \
  --lean-output work/construction-witnesses.lean \
  --lean-manifest work/construction-witnesses.json \
  --output work/construction-results.json
```

The exporter revalidates each recipe and requested value against current
Lean-status inputs, then reconstructs the proof from the canonical declarations,
transfer rules and intermediate facts. Shared facts are proved once. It emits
no witness for refuted or unresolved queries. The manifest maps original query
indices to normalized recipes, signed assignments, carrier types, conjunction
theorems and existential theorems. `--lean-manifest` is optional and requires
`--lean-output`; the JSON report also contains the mapping and source digest.
Proof files, manifests, reports and caches must use distinct paths and cannot
overwrite input files or the cache lock.

With `--assume`, the generated theorems take explicit proposition hypotheses
for those assumptions. Recorded implications between axioms are reconstructed
as proofs, including when a construction's carrier depends on an axiom proof.
Every final conjunction and existence theorem includes an
`assert_standard_axioms` check; extra assumptions are binders, not global axioms.

Generation leaves the status `generated-unchecked`. Check the emitted file
against the pinned library before treating it as a certificate:

```sh
(cd lean && lake env lean ../work/construction-witnesses.lean)
```

This checks the generated proofs using the existing library cache. It does not
require a clean library build. Compilation is separate from search, and neither
generation nor compilation inserts new records into the published studies.

## Batches, budgets and continuation

`--queries FILE` reads a JSON list of query strings. It may be combined with
repeated `--query` arguments and `--study-inventory FILE`. Use `--output FILE`
to save a report; this must be a different file from the search cache.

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
except the state limit applies to the active retained states. The reported
`evaluations` is cumulative. `--seconds 0` performs lookup without expansion.

By default, search stops when every query has a witness or refutation. Use
`--saturate` to continue within the budgets, building a reusable database for
future questions. Repeating the command with the same cache resumes its agenda;
queries can change freely. Ctrl-C saves the current state when `--cache` is set.
The command holds an exclusive lock on its cache for the entire invocation.
A second process using that cache fails immediately instead of overwriting its
progress. Use separate cache files for independent concurrent searches.

`--recipe 'product(space-a,space-b)'` adds an explicitly supplied seed.
`--recipes-file FILE` reads one recipe per line; blank lines and lines beginning
with `#` are ignored. Recipes are normalized and deduplicated, and malformed
lines report the file and line number. Names, arities and transitive requirements
are checked before accepting seeds. Existing named constructions are already
seeds. `--operators product,sum` restricts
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

## Reusing a study inventory

An existing JSON report from `tools/study_inventory.py` can supply the remaining
full-row queries and useful recipe seeds directly:

```sh
uv run python -m topology_by_example.construct \
  --study-inventory work/study/inventory.json \
  --recipes-file work/study/additional-recipes.txt \
  --cache work/study/construction-search.json --progress \
  --seconds 30 --max-evaluations 100000 --max-states 10000 \
  --output work/study/construction-results.json
```

The loader validates the ordered canonical property IDs and binary row lengths.
Repeated patterns are merged, including overlap between `rows` and
`source_refuted_rows`. Source-refuted rows remain candidate queries: a source
exclusion is not a canonical proof. Stored row counts and property claims do not
establish coverage. Every suggested witness is re-evaluated using only current
Lean-status inputs under the explicitly requested axiom context. A stale or
partial witness leaves its row in the query batch unless another replayed recipe
establishes every requested value. A fully covered inventory is a successful
empty batch.

Seeds include every validated recipe from saved `witness_recipes`, witness
lists and `incomplete_witnesses`. Recipes with the same study pattern can differ
on properties useful to later constructions, so inventory loading does not
discard them. The search's full-state dominance comparison handles pruning.
The cheapest currently verified recipe for each full pattern is used only to
record coverage: cost means expression-node count, then normalized text length,
then text. Property lists attached to partial recipes are not used as evidence.
Source-supported witness names are
also only recipe suggestions; `validate_recipe` must accept their actual spaces,
operators, arities and transitive requirements. Source-only names, unavailable
recipes and unmet conditional requirements are skipped with reasons. A name's
prefix never decides whether it is canonical.

The report's inventory audit distinguishes raw row records, unique candidate
patterns, merged duplicates, currently covered rows, remaining queries, seeds,
skipped recipes and stale witness claims. The loader does not rerun SAT
projection or construction search and does not discover candidate patterns
absent from the saved inventory. Regenerate the inventory separately when you
need to update its candidate universe; use the existing file for repeated
construction attempts.

## What the cache establishes

States include every recorded signed property and established side condition,
not just the query's coordinates. Within the fixed monotone transfer calculus,
a state containing all facts of another state can represent it in future
applications. The search retains maximal full-information states and retires
dominated ones. It never prunes using study coordinates alone. A hidden property
useful to a later construction is part of the dominance comparison.

Unary applications and both orders of binary applications, including repeated
arguments, are scheduled lazily. Each active state has a cursor in a round-robin
queue. New discoveries join that queue immediately, so their consequences can
be explored without finishing all pairs of older states first. The report
includes active and retired states and transitions that use constructed inputs.
Finite states guarantee theoretical termination without caps, not practical
completion for a large library. Dominance and representative selection do not
guarantee the shortest possible recipe; witness selection compares the retained
matches.

Cache files are JSON, with a corruption checksum and fingerprints of content,
Python implementation and the available Lean pin. Writes use a unique temporary
file, flush it to disk, then replace the previous checkpoint atomically. Restoring
re-evaluates retained recipes, compares their full states, and validates active
IDs and agenda cursors. A stale cache fails explicitly. `--refresh` replays
still-valid saved recipes against changed content, includes current canonical
seeds, and restarts the transition agenda. Invalid old recipes are reported as
skipped. Earlier version-1 caches require `--refresh`; no stale saturation claim
is reused.

A restored cursor is not a closure certificate: before reporting exhaustion,
the tool replays the transition agenda under the normal expansion budgets.
That additional work is unnecessary for a witness lookup. Reporting exhaustion
after restore requires one uninterrupted complete closure audit; repeated
shorter runs still discover witnesses but cannot accumulate this certification
across invocations. No cache or SAT core is presented as a Lean proof.
