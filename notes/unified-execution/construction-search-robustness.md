# Construction search robustness checkpoint

The owner replaced the deferred mathematical app goal with a dedicated tooling
goal. This checkpoint completes that tooling work; it does not resume or complete
the three mathematical workstreams. The command and proof-export workflow are in
[the guide](../../docs/construction-search.md).

## Implementation

Search retains maximal full-information states, including every signed primary
and secondary property and every established side condition. Inclusion of these
states supports dominance within the fixed monotone transfer calculus. It never
merges states merely because their study coordinates agree. The inventory loader
also retains every validated recipe as a seed; its cheapest-per-pattern choice
is used only to report existing coverage.

A lazy round-robin agenda interleaves active states and the binary operators for
each ordered argument pair. Newly generated states enter the queue immediately.
Unary applications, both binary argument orders and repeated arguments are
covered without allocating a quadratic queue. Retired states leave stable holes
in the ID space and their cached evaluator inputs are released.

Direct inventory input, recipe files, phase/progress reporting and compact text
summaries remove the need for ad hoc orchestration scripts. All saved claims are
replayed. Source refutations do not remove canonical queries. Inventory replay,
checkpoint restoration and seed admission share the search's private Lean-only
evaluation cache, so a recipe is not computed again at each stage.

Checkpoints have implementation/content fingerprints, strict structural checks,
canonical state replay, atomic replacement and an exclusive process lock.
SIGINT is deferred across short state mutations and agenda acknowledgements,
leaving both the live object and its saved state usable after interruption.
Malformed inputs and colliding input/output paths fail explicitly. Version-1
search caches and older agenda layouts can reuse recipes through `--refresh`.
An exhaustion claim after restoration requires one uninterrupted complete audit
of the final transition closure; repeated shorter invocations can find witnesses
but do not accumulate that negative certification.

`--lean-output` emits proofs of each successful query's requested signed
properties and an actual-space existence theorem. Heterogeneous partial queries
and explicit axiom contexts are supported. Intermediate facts are shared with
the existing study witness generator through one proof engine. Required axioms
in carrier types and direct proofs become explicit binders or proved consequences
of those binders. Only used characterisation templates are reconstructed.
Every final theorem has a standard-axiom audit. Output remains labelled
`generated-unchecked` until its separate Lean compilation succeeds.

## Study experiment

The frozen implementation queried all 659 remaining rows of the historical
418-witness, 1,077-candidate inventory. Its loader replayed 8,844 normalized
canonical recipe seeds and reported 224 unavailable or conditional suggestions.
No stored witness claim was stale. These inputs include more complete-pattern
recipes than the original study search, because hidden facts must be preserved.

| Run | Cumulative transitions | Active states | Transitions using newly generated states | New witnessed queries | End-to-end time |
| --- | ---: | ---: | ---: | ---: | ---: |
| Fresh | 100,000 | 6,982 | 11,428 | 3 | 48.71 s |
| Resumed once | 200,000 | 7,889 | 37,028 | 4 | 59.63 s for this invocation |

Each run stopped at its transition budget. Expansion took approximately 26 and
31 seconds respectively; the totals also include loading, replay, diagnostics
and, for the resumed run, automatic Lean export. The final source fingerprint is
`e2bc62455692496fb9365d28a306e8a93e8528a69a819471f7076cfa66ffb986`.
The final state has depth-three discoveries and 2,575 retired states. It has not
exhausted the construction calculus. The three metrizable candidates remain
unanswered, and no new canonical refutation was found.

Earlier bounded runs during development found **six** distinct previously
unwitnessed full patterns in total; four of those were rediscovered by the final
benchmark. All six have generated full-property conjunction and actual-space
existence proofs checked in Lean. Their recipes are saved in the
[study recipe list](../connectedness-separation-study/depth-two-witnesses.txt).
Together with the previous 418 witnesses, this gives 424 known witnessed
patterns and 653 candidates still requiring work. This is not a regenerated
merged classification certificate or publication of the seventh study.

The previous tool made 421,967 transitions without feeding any newly generated
state back as a pivot and found no new row. The new tests and real witnesses
identify a practical search limitation in that zero-yield result. Different seed
sets and schedules prevent treating the timings as a controlled throughput
comparison; bounded yield remains sensitive to scheduling. Nothing here proves
that the remaining rows are inaccessible to the recorded constructions.

## Verification and check cadence

Independent tests compare the optimized closure with a separate unpruned
literal-set solver across five synthetic calculi and all 80 signed partial
assignments in each. They cover hidden facts, side conditions, asymmetric
transfers, all insertion orders of an antichain fixture, dynamic state/operator
fairness, one-step resumptions and conditional contexts. Real SIGINT injection
tests interrupt admission and acknowledgement with and without input retirement.
Inventory, malformed cache, file locking, legacy refresh, cache reuse and proof
export regressions cover the command workflow. A separate agent reviewed the
implementation and proof boundaries.

The single full Python gate passed **all 1,017 tests in 274.41 seconds**.
It includes the complete construction, export and legacy certificate suites,
canonical validation, generated-file checks and both publishing modes.
`git diff --check` also passes. No canonical Lean source, generated library assertion, build configuration or pin
changed after `a4311c9e`; its clean warning-free build and full lint remain valid.
Only newly emitted witness proofs require compilation. The full Python suite
already covers content checks, generated-file freshness and both real site modes;
equivalent standalone commands are not repeated. CI is observed asynchronously
after publication and does not block subsequent goal work.

The final exporter-generated six-row proof file passed Lean with no warnings
in 14.72 seconds (SHA-256
`0823636e67da4f02658f823dd3b3b1fcfb89dc23b63c7321f33ad6b3efda47b1`).
A second generated file checked Nyikos's diamond-dependent carrier, a Luzin
construction using the derived CH assumption, and a partial-property closed
extension query in 3.72 seconds, again without warnings (SHA-256
`922d0298286fe21f7fa7b5b86716d5c0a32ccdf787b4811bb2f81c14598f8e55`).
These are verification elapsed times while the Python gate was running.

Raw benchmark reports, caches, proof sources, hashes and validation logs are in
ignored `work/robust-search/`, with the frozen benchmark under its `final/`
subdirectory. They are reproducible tooling artifacts, not imported source data.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
