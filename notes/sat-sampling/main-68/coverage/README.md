# All 297 signed triples in the narrow 68-property experiment

[The ledger](coverage.csv) follows the [original query list](../narrow/triples.csv)
in order, including the queries the sample missed. The starting point was
PR #895 at `ab9ad0f35`, merged locally as `43d4e8392`. On the integrated
mathematical inputs at `b4fe8496c` the two searches agree on every status.

| Status | Triples | Evidence |
|---|---:|---|
| Witness | 292 | 64 use a named space directly and 228 use a construction |
| Impossible in ZFC | 2 | Fully T₄ and pseudocompact imply compact and hence countably compact |
| Conditional exclusion | 1 | CH rules out second countability together with biconnectedness and no countable dispersion set |
| Open | 2 | The two scattered-space questions are equivalent and have conditional witnesses |
| Missing | 0 | Every original query has an entry |

Only the first two lines decide existence in ZFC. The last two
nonempty lines count towards the owner's restricted coverage criterion.
Neither line establishes independence. A row of 68 signs can still fail
to have a witness when all its triples have witnesses.

## Effect on the original sample

All 100 [original narrow draws](../narrow/sample.csv) survive the five
new exclusions and deferrals. The 50 draws with a gap of size three
therefore have **all their triples witnessed**. This changes the next
search for missing witnesses to width four or more.

For an exact comparison hold the [original formula](../narrow/search.cnf)
fixed. Of its 8,303,457 rows, 4,161,065 contained a triple gap. For
each ledger entry without an unconditional witness, negate the three
signs and add their disjunction as a clause. The two impossibilities
remove 53,942 rows between them. The CH exclusion removes 200 further
rows, and the two open questions set aside 40 more between them. This
leaves **8,249,275** rows, including 4,106,883 whose former triple gaps
now all have examples. These figures isolate the effect of the five
clauses. They do not include other changes a fresh projection of the
whole catalogue might produce.

The calculation used a binary decision diagram in the original DIMACS
variable order. Counting after adjoining the five clauses together
and counting after the successive exclusions gave the same result.

As a separate check at `430d87930`, we enumerated all
$8\binom{68}{3}=400{,}928$ signed triples. We asked a SAT solver which
extended to a row of the original 348 clauses plus the five above.
Exactly 41,851 were filtered out. For each sign we indexed the
unconditional profiles carrying it among the extended search's 11,574
profiles. For **all 359,077 surviving triples** the three index sets
had nonempty intersection. Thus no triple gap remains even when we
start from the formula independently of the original query list.

## Named applications

At `caa5e8974` six recipes from the ledger have their own pages.
They account for 77 of the original witness choices. Two more examples
apply the [ultrafilter attachment](../../../../content/operators/ultrafilter-attachment.md)
to totally disconnected spaces with opposite answers to countable
metacompactness. The attachment preserves both answers.

| Named space | Original choices of this recipe | Triples it witnesses |
|---|---:|---:|
| [Closed extension of the discrete double power set of the reals](../../../../content/spaces/closed-extension-discrete-supercontinuum/index.md) | 30 | 62 |
| [Gap grid times the large $\ell^1$ space](../../../../content/spaces/gap-grid-times-l1/index.md) | 28 | 44 |
| [Diagonal sequence line times Chen’s dcpo](../../../../content/spaces/diagonal-sequence-line-times-chen/index.md) | 14 | 14 |
| [One-point compactification of the discrete double power set](../../../../content/spaces/compactification-discrete-supercontinuum/index.md) | 2 | 3 |
| [Alexandroff duplicate of Novák’s space](../../../../content/spaces/duplicate-novak-space/index.md) | 2 | 2 |
| [Wedge of two cocountable lines](../../../../content/spaces/cocountable-wedge/index.md) | 1 | 1 |
| [Uniform attachment to the discrete double power set](../../../../content/spaces/uniform-attachment-discrete-supercontinuum/index.md) | 0 | 19 |
| [Uniform attachment to the diagonal sequence line](../../../../content/spaces/uniform-attachment-diagonal-sequence-line/index.md) | 0 | 2 |

The last column counts all matching triples after closing each named
space under the unconditional catalogue rules. The sets overlap.
Their union contains 112 triples, of which 89 previously had no named
witness. The replay now picks 153 named witnesses and 139 composite
witnesses, counting one choice per triple. Every original choice still
works. The 297 statuses agree in the original ledger and both new runs.

## Replay

From the repository root run the following to compare decisions.
The original revision `c45be8287` also reproduces the ledger byte for
byte. Later revisions can select a new name for the same construction
or a different example witnessing the same triple.

```sh
uv run tools/main_triples.py --require-complete --out work/triples/replay.csv
uv run tools/main_triples.py --full-search --require-complete --out work/triples/extended.csv
cut -d, -f1,2 notes/sat-sampling/main-68/coverage/coverage.csv > work/triples/decisions.csv
cut -d, -f1,2 work/triples/replay.csv | diff -u work/triples/decisions.csv -
cut -d, -f1,2 work/triples/extended.csv | diff -u work/triples/decisions.csv -
```

The first command uses only canonical catalogue evidence, the
[42 explicit recipes](recipes.txt) and the CH context. It requires 297
distinct queries on three distinct main properties. Each witness has
all three signs on **one** profile. Each inner construction uses its own
operand profiles and the verified transfer rules, and the resulting
profile is closed under the implications. For an exclusion a second SAT
solver checks that the recorded core suffices. The empty key in the
evidence dictionaries denotes no extra assumption. A named hypothesis
applies only to its entry. A witness in one model alone leaves the query
undecided. A declared open question must match all three signs exactly.

The extended search also draws on the pair audit, the study recipes,
the signed solution catalogue and additional consistency contexts.
Its output can include several contexts for one result. The ledger uses
the smaller replay so every witness can be checked without relying on
inference of the direction of a historical award. See the
[verification guide](../../../../docs/verification.md) for the kernel
check of the inputs. Python assembles the profiles and checks the SAT
consequences.

## Where the gaps went

* All 188 queries requiring cardinality above $2^{\mathfrak c}$ have
  witnesses. For example, the closed extension of the discrete
  double power set of the reals accounts for 30, and the product of the gap grid with the
  large $\ell^1$ space accounts for 28.
* Of the 38 queries combining biconnectedness with absence of a countable
  dispersion set, 37 have witnesses. The
  [fan bridge tree](../../../../content/spaces/fan-bridge-tree/index.md)
  supplies all five positive tests for a σ-locally finite base, first
  countability, the Fréchet–Urysohn property, sequentiality and countable
  tightness. [Partial binary rows](../../../../content/spaces/partial-binary-rows/index.md)
  handle separability, and the
  [cube extension](../../../../content/spaces/ultrafilter-cube-extension/index.md)
  handles local compactness. These are separate examples.
  [Second countability under CH](../../../../content/theorems/ch-second-countable-biconnected-implies-countable-dispersion-set.md)
  gives the one conditional exclusion. See the
  [forcing investigation](research.md#second-countability-after-adding-cohen-reals).
* The [punctured continuum cube](../../../../content/spaces/punctured-continuum-cube/index.md)
  witnesses three failures of countable metacompactness. The
  [ultrafilter chain](../../../../content/spaces/ultrafilter-chain/index.md)
  settles TBE-OP-4832 with a completely normal countably compact space
  failing sequential compactness. The lack of a T₁ requirement matters.
* The [compactness implication](../../../../content/theorems/fully-t4-pseudocompact-implies-compact.md)
  exposes Evgenii Pavlov’s argument for TBE-OP-7893, 8951 and 9152 in the
  [consolidated module](../../../../lean/TopologyByExample/OpenProblems/Resolved/MultiCataloguePart05.lean).
* The two [scattered questions](../../../../content/problems/scattered-perfect-normality.md)
  ask for a perfectly normal scattered space without a clopen base or
  without clopen separation of points. Their
  [equivalence and the CH direction](../../../../lean/TopologyByExample/OpenProblems/Solutions/ScatteredSeparation.lean)
  use the existing scattered plane construction. The
  [investigation under Martin's axiom](scattered.md) is informal.
  Consistency of nonexistence remains unresolved here.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
