# Sparse studies

A study specifies an ordered list of properties, an optional ambient class
and a file of selected witnesses. For example, in a study record

```yaml
sparse:
  witnesses: certificates/connectedness-separation-covering/witnesses.json
  allow_unresolved: true
  conditional_recipes:
    - recipe: compact-suslin-interval
      axioms: [binary-souslin-tree]
```

The file is relative to `content/`. Its `format` is
`topology-by-example.sparse-witnesses.v1`. Each entry of `witnesses`
has a `pattern` of zeros and ones and a `recipe`. Bit zero is the first
property. An entry can name a canonical space, a composition of constructors,
or a catalogue problem with a proved existential statement matching the row.
A proof can also supply an operand. For example,
`product(finite-discrete, solution(tbe-op-6213))` uses two copies of a
space satisfying the proved statement. Each distinct problem supplies
a separate carrier with only the stated signs. The checker applies the
ordinary implication and operator laws, including any side conditions
proved from those signs by the implications in `content/conditions.yaml`.
It checks the ambient class and every target sign on the result. A
half award or a refutation cannot supply a carrier. The temporary names
exist only during replay and never enter the space catalogue.

Assumptions for conditional constructions stay in the study record.

## Checking the installed studies

```sh
uv run python -m topology_by_example.study_replay
uv run pytest tests/test_sparse_study_data.py
```

The first command takes optional study IDs. It computes the SAT projection
and recomputes the signed properties of each construction, checking ambient
requirements and separating axiom contexts. The integration tests also
check the exact candidate set against clauses read independently from the
catalogue. The [verification guide](../verification.md) describes the separate
Lean checks of the original claims and the solution ledger.

The projection is an upper bound. A satisfying assignment by itself need
not be realisable. The distinct unconditional witnesses give a lower bound.
A study may deliberately leave gaps. Setting `allow_unresolved: true` makes
these visible without declaring new research problems.

## Changing a selection

Use `uv run tools/select_study_witnesses.py --reselect-witnesses STUDY` to
consider named alternatives. Use `--add-solution STUDY:TBE-OP-NNNN:BITS`
to add an exact, proved catalogue witness. To fill gaps, run
`uv run tools/select_study_witnesses.py --share STUDY [STUDY ...]`.
It tries named spaces first, then replays the unconditional compound examples
from every sparse study. Each selection must meet the destination's ambient
hypotheses and determine every requested property. An existential solution
cannot serve as a named operand. Conditional recipes stay in their own contexts.
All three operations check the selected recipes before writing the JSON file. No derived profiles, manifests or
proof modules need refreshing. See [study updates](../study-update.md) for
the research workflow.

## Resolution counts and assumptions

The status report preserves `rows.unresolved`: it counts candidates without an
unconditional witness or an existing researched-open/independent classification.
A one-sided conditional example does not change that outcome. The ZFC bounds in
`realised` continue to use only the unconditional witness lower bound and the
candidate-cover upper bound.

Additional status fields count distinct candidate patterns:

- `rows.conditional_only`: conditional witness patterns after removing
  unconditional and independent patterns;
- `rows.conditional_refuted_only`: candidates with a formal conditional
  refutation, after also removing the conditional witness patterns;
- `rows.checked_resolved`: the union of unconditional, independent and
  conditional witness/refutation patterns;
- `rows.without_checked_resolution`: candidates outside that union;
- `conditional_contexts`: each sorted explicit axiom list, its number of distinct
  `witness_patterns`, and its additional `conditional_only` patterns. Contexts
  with refutations also report `refuted_patterns` and `conditional_refuted_only`.

Repeated recipes or overlapping contexts never increase the union count. Counts
within different contexts may overlap and must not be added together. Researched
open questions retain their separate outcome and problem links. A conditional
example may answer existence under its assumptions while the ZFC question stays
unresolved; one conditional side alone does not establish independence.
Conditional refutations come only from applicable status-`lean` clauses with
formal declarations and formal axiom statements; their assumptions remain
explicit. Resolution credit also requires recorded consistency evidence for the
whole context; it is never inferred from the conditional deduction itself.

`resolution_counts_checked` is true only when the current sparse report
passes validation. Otherwise the checked counts are zero and every candidate
is included in `without_checked_resolution`. Publication also requires the
separate checks of the original claims.
