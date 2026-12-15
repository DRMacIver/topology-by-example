# A connected collection of 878 forbidden triples

The [table](triples.csv) covers all 305 properties at the time of the search.
Each row specifies three signed properties. Lean proves the exclusion and
supplies three spaces, one for each pair. Two rows are adjacent when they
share two properties **with both signs preserved**. The resulting graph has
2,517 edges. Of 1,673 distinct signed pairs, 542 occur more than once.
291 properties occur in at least three triples.

| Part of the collection | Triples | Properties | Connected |
| --- | ---: | ---: | --- |
| Unconditional exclusions and witnesses | 866 | 295 | Yes |
| All unconditional exclusions | 867 | 296 | Yes |
| Including exclusions under failure of CH | 878 | 305 | Yes |

The rows T001–T658 already cover all 305 properties. They are irredundant
over the original propositional theory in the precise sense below.
The other 220 rows connect them. The `parent` column supplies a spanning tree
rooted at T003, of depth 16. One can start at any row and follow its parents
to the root, changing just one signed property at a time.

## Reading a row

A tilde negates a property. The columns `ab`, `ac`, `bc` name spaces for the
corresponding pairs of columns `a`, `b`, `c`. The same pair always uses the
same space. Across the whole table there are 157 different space identifiers.

For [T020](../../content/theorems/dieudonne-complete-pseudocompact-implies-compact.md) the assertion is that every pseudocompact Dieudonné-complete
space is compact. In a compatible complete uniformity, failure of total
boundedness would allow an infinite separated sequence and hence an
unbounded continuous function. The three ways to omit a condition are
visible in the table.

| Conditions retained | Witness |
| --- | --- |
| Noncompact and Dieudonné-complete | [The rationals](../../content/spaces/rationals/index.md) |
| Noncompact and pseudocompact | [The first uncountable ordinal](../../content/spaces/omega-one/index.md) |
| Dieudonné-complete and pseudocompact | [The circle](../../content/spaces/circle/index.md) |

T020 has eight neighbours, including at least one on each of its three pairs.
Other starting points are T016 (a winning Menger strategy on a metrizable
space gives a countable compact cover), T017 (a closed discrete kernel
for a neighbourhood assignment in a Menger T₁ space), T018 (hemicompactness
from the metrizable k-Menger property), T021 (pseudoradial spaces with
Gδ points are sequential) and T024 (local contractibility from local
orderability and local path connectedness).

* A plain space name uses the ZFC profile directly, in 1,435 pairs.
  A leading `+` uses additional deductions or [supplementary facts](examples.txt),
  in 229 pairs. The remaining nine pairs have `@ch`, meaning that the
  example has size continuum and CH identifies this cardinal with ℵ₁.
* The `argument` column points to [informal proofs](arguments.md) and
  [auxiliary forbidden conjunctions](rules.txt). Each label can have
  several lines. For instance the first R5 line corresponds to `r5_1` in
  [SeparationRadial.lean](../../lean/TopologyByExample/ForbiddenTriples/SeparationRadial.lean).
  There are 82 such lemmas in 50 groups. Many different rows use the same
  mathematics with different ways of recognizing the hypotheses.
* The [search record](leads.md) gives counterexamples, replacements,
  the Menger product question and four further results.

## How the models enter

A pair may be witnessed in a different model from the one in which all
three conditions are impossible. T663 has a ZFC exclusion and uses CH for
the pair consisting of size ℵ₁ and being a manifold with boundary.

For **each** of the eleven rows marked `~ch` there is also a Lean proof
realizing the *whole triple* under CH. Thus none of these exclusions can
be upgraded to a ZFC exclusion assuming consistency. In T005–T012, T666
and T669 the obstruction is that a Hausdorff space of size ℵ₁ under failure
of CH is too small to contain the image of a nonconstant path. The CH
witness for T666 is the real line. In each of the other ten conditional
rows the space in the `@ch` entry witnesses the whole triple.

**T004 needs the distinction between models.** Its properties are size below
every measurable cardinal, size ℵ₁ and being a manifold with boundary.
Under failure of CH the last two conditions already conflict. A manifold
with a positive-dimensional chart has at least continuum many points,
while one with only zero-dimensional charts is countable. Under CH the
unit interval realizes all three. The first condition is intentionally
unused in the exclusion. Insisting on minimality in a single model for
a triple involving this property would require a measurable cardinal in
that model. Indeed, in its absence the property holds of every space.

The consistency statements use the project's
[CH independence certificate](../../lean/TopologyByExample/Axioms/Independence/CH.lean).
They package implications from CH and its negation with the corresponding
relative consistency certificates. This uses the project's semantics for
consistent hypotheses, without translating the topological statements
themselves into the first-order language of set theory.

## Selection and scope of novelty

The comparison point is commit `05b0a9b9ff5b67e35bc464ad35509a908d8864eb`.
The baseline consists of 1,835 Boolean clauses from the content implications,
characterizations and conditions represented by `Refutations`. Novelty here
means the assignment was consistent with that theory. This test says
nothing about priority in the literature or whether a more specialized
theorem exists elsewhere in Lean.

1. Index named spaces by signed property. Intersect these sets to find
   witnessed pairs. Close profiles under additional lemmas, allowing
   contraposition, always keeping each space separate. Look for triples
   with all three pairs witnessed and a derivation of impossibility.
   The absence of a known space by itself proves nothing.
2. Remove rows already excluded by the baseline. For a stricter screen,
   pool even the three conditional implications and 413 original catalogue
   clauses. On integrating main through `f3b9786f7`, the same test passed
   with 435 catalogue clauses. This deliberately treats every mixed literature resolution
   as a disproof when filtering. Those extra clauses are never used to
   prove anything. The screen omits the two catalogue disproofs obtained
   in this work. Every selected row passes even this stricter test.
3. Start with individually interesting arguments. Give priority to
   scarce properties, underrepresented arguments, and already shared
   pairs. Maintain a Boolean assignment for each proposed core row
   satisfying that row, the baseline and the *exclusions* of every
   other core row. This is the irredundance check. Such a Boolean
   assignment is a device for comparing clauses, not a space.
4. Connect the components by paths of witnessed triples, charging for
   extra vertices. Replace lost paths when an argument or witness fails.
   Reject equivalent assignments modulo the baseline, including among
   the links. The irredundance claim applies to the core before adjoining
   the links. No optimality is claimed.

## Checking the results

From the repository root, with dependencies and the pinned Lean cache available,
run

```sh
uv run notes/forbidden-triples/publication.py --explain T020
uv run notes/forbidden-triples/generate.py --check
(cd lean && lake build --wfail TopologyByExample.ForbiddenTriples.Generated.Sharpness)
uv run notes/forbidden-triples/audit.py --lean --explain T016
```

[The publication check](publication.py) looks up each exclusion, including
its exact signs and assumptions, in the **current** theorem records. The
878 triples and 82 auxiliary results share 35 statements, giving 925
distinct pages. Six of these already existed when the results were added.
Use `--explain` with a row number or an auxiliary name such as `k6_1` to
find its page. The check also verifies each named pair, each full example
under CH, the additional space facts and the counterexamples in the search
record against the current Lean-backed space profiles.

[The audit](audit.py) rechecks the selection by SAT, checks the pair facts
and spanning tree, and recomputes connectivity after deleting conditional
rows. With `--lean` it also checks the exported statements directly
against the Lean expressions in the property records. This gives 1,778
type checks independent of the proof generator. Omit `--lean` to run
without a Lean build and `--explain` for summary statistics. The audit and proof generator
read the [original inputs](baseline.py) from Git at
`da64afa008eb2d7b49fa74125888501e4e11dec1`, before the implications were
published. This keeps the new theorems out of their own proofs and novelty
checks. If the commit is unavailable in a shallow clone, pass
`--baseline PATH` pointing at a checkout of that revision.

[The generator](generate.py) separately constructs proof terms from the
canonical statements and the [subject modules](../../lean/TopologyByExample/ForbiddenTriples/).
It uses propagation and, where needed, a case split. To regenerate, omit
`--check`. The generated files are imported by the library. The Lean kernel
checks both signs on the same space for each pair, including transport to
a single small copy for large ordinal carriers. Each exclusion, witness
and consistency bundle is checked for standard axioms.

```lean
import TopologyByExample.ForbiddenTriples.Generated.Sharpness

open TopologyByExample.ForbiddenTriples

#check T020
#check T020_pairs
#check T004_example
#check T004Split
```

The exclusions are in `Exclusions0` through `Exclusions3`, in groups of
225. [Sharpness.lean](../../lean/TopologyByExample/ForbiddenTriples/Generated/Sharpness.lean)
groups the three existential theorems for each row, and identifies the
hypotheses needed on each face. The individual spaces occur in `Witness0`
through `Witness7`.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
