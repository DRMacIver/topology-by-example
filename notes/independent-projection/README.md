# How independent are the 32 properties?

The numbering is the order in [count.py](count.py), starting at one.
There are $2^{32}=4,294,967,296$ total assignments.

**All assignments on 17 of the properties occur**, while at most
**2,187,288,576** full assignments can occur (about **50.92678%**).
Lean proves both statements and the stronger upper bound of
**1,552,120,832** under CH (about **36.13813%**). Of the assignments
excluded by the 25 unconditional restrictions, **93.45%** are already
excluded by those using at most four coordinates.

The [proof guide](formalisation/research.md) separates the results by
what still needs verification.

| Lower bound on full assignments | Hypotheses and verification |
| ---: | --- |
| 131,072 | Unconditional Lean theorem from 17 independent coordinates |
| 797,342 | External count using the catalogue and disjoint sums |
| 29,908,928 | Unconditional Lean theorem from the proved construction terms |
| 33,857,152 (0.78830%) | Informal ZFC construction, with one input still needed by the Lean proof |
| 37,260,832 | Lean theorem assuming $\aleph_1<\mathfrak c$ |
| 45,227,056 (1.05302%) | Conditional target with two further inputs still needed under failure of CH |

The [construction argument](constructions.md) aims to realise the last
family simultaneously in a single model. Lean checks both large counts,
the topological argument combining the inputs and 48 of the 51 terms in ZFC, plus one under failure of CH.
The two large lower bounds remain conditional in Lean. The original
spine argument for (26,29) also has a gap in radiality.

The upper bounds are exact counts for the projected theories.
The CH count bounds how many
individual assignments could have ZFC existence proofs, assuming
consistency. The larger upper bound applies to existence in *some* model.
The interval between the bounds remains wide.

## How much do long clauses do?

On the initial checkout at `7f72b9b9f` there were no restrictions in the
ZFC projection, including restrictions via auxiliary properties.
The ten implications and three sum equivalences at `26232392f` give the
following counts. Width counts the original coordinates in a minimal
forbidden partial assignment, irrespective of auxiliary properties
needed in proofs.

| Maximum width | Cumulative prime clauses | Assignments left | Fraction |
| ---: | ---: | ---: | ---: |
| 2 | 0 | 4,294,967,296 | 100% |
| 3 | 3 | 3,053,453,312 | 71.09375% |
| 4 | 11 | 2,325,315,584 | 54.14047% |
| 5 | 14 | 2,275,901,440 | 52.98996% |
| 6 | 24 | 2,188,476,416 | 50.95444% |
| 7 | 25 | 2,187,288,576 | 50.92678% |

Thus **93.45% of the exclusions obtained here follow from clauses of
width at most four**. Although there are more prime clauses of width
five or more, they add only 3.21 percentage points. This is evidence
against the need for long clauses to get substantial restrictions.
The width distribution of future discoveries could be quite different.

Here are all three forbidden triples. A minus sign means the property fails.

* **1, 16, 26.** In a collectionwise normal space a closed discrete set
  admits a discrete open expansion. A weakly Lindelöf space cannot have
  an uncountable such family. See [the extent proof](../../content/theorems/weakly-lindelof-collectionwise-normal-extent.md).
* **13, 18, −24** and **18, −24, 30.** Strong local homogeneity gives
  open orbits. Each is also closed, so paths stay within one orbit.
  Both 13 and 30 imply finitely many path components by degree-zero
  homology. The finite rational Betti numbers in the definition of 13
  matter here. These two triples already exclude 18.75% of the cube.

The program finds witnesses after deleting any one entry in any of those
triples. The same holds for **−5, 7, 10, 18**, **−5, 7, 18, 27**
and **1, −5, 7, 18**. These six are minimal as mathematical obstructions.
For the rest minimality is only relative to the projected theory.

A different width-four mechanism uses 9 and 22. An abelian fundamental
group with zero abelianisation is trivial. Either 4 or 20 makes path
components open, so 3 follows. The unique width-seven obstruction is
**2, 7, 8, −15, 17, 18, 21**. Open orbits and the D property give
$T_1$. Radiality and countable $\pi$-character provide approximating
sequences from a dense set of size at most $\mathfrak c$. Finite covering
dimension bounds the number of limits per sequence in a $T_1$ space.
Consequently the cardinality is at most $\mathfrak c$. See the
[Lean proofs](../../lean/TopologyByExample/Theorems/OrbitCoverBounds.lean).

With CH the projection has 47 prime clauses and leaves 1,552,120,832
assignments. For example 7 together with failure of 16 now forces
Lindelöfness, since every closed discrete kernel is countable.
The additional 635,167,744 exclusions here are conditional.

## A restriction on the signs of all possible obstructions

Delete 13, 24, 28 and 32, and reverse the signs of 14 and 16. On the
remaining 28 coordinates the value for a disjoint sum is the coordinatewise
conjunction. Thus **any minimal forbidden partial assignment on these
coordinates has at most one negative entry** in this convention. If there
were two, take a witness after dropping each of them in turn. Their sum
realises the forbidden assignment. This conclusion concerns the actual
mathematics and holds even for restrictions missing from the database.

Equivalently, for a list of demanded positives, find a space meeting them
which fails each desired negative in turn. Take the finite sum of the
witnesses. If there are no negatives, one still needs a witness meeting
all positives. This is why it is useful to search for spaces with only a
few failures. Individual failures can be supplied independently, while
the positive requirements must be maintained simultaneously.

## What the existing examples support

Using the 1,257 catalogue spaces without extra axioms and 119 products
in [count.py](count.py), retain only signed facts with Lean derivations.
Use the conjunction test above even when other facts are unknown.

| Width on the 28 coordinates | Signed patterns witnessed by sums | Excluded by ZFC projection | Undecided by these tests |
| ---: | ---: | ---: | ---: |
| 2 | 1,511 | 0 | 1 |
| 3 | 25,931 | 1 | 276 |
| 4 | 315,119 | 58 | 12,423 |
| 5 | 2,869,875 | 1,579 | 273,506 |

The missing pair is 18 and −23. These are counts of partial assignments,
which should not be extrapolated to total assignments.

The same test finds **400,944** complete 28-coordinate assignments.
Double each space to make 28 false by the swap. For the other sign,
the program requires one extra summand with the fixed-point property
and restricts the rest to summands that cannot have a component of that
homeomorphism type. For a singleton it suffices that the other spaces
have no isolated points, since the singleton is open in the sum.
For a nontrivial connected marker, other summands can be connected and
distinguished by a property, totally disconnected, or anticompact where
the marker is infinite compact. The marker is preserved and therefore
forces a fixed point. The union over the six choices of marker gives
**396,398** further assignments, after removing duplicates.

This proves at least **797,342** different 32-coordinate assignments
unconditionally, since each distinct projection onto 29 coordinates
has at least one completion. The other three values need never be
inferred. This combinatorial use of checked inputs is external to Lean.

In fact **all $2^{17}$ assignments** on 2, 6, 8, 9, 10, 12, 15, 16, 19,
21, 22, 23, 25, 27, 28, 29 and 31 occur in ZFC. The program prints a
neutral space and one space reversing each of the 16 coordinates other
than 28. Add the desired summands. For 28 true start with the unit
interval and use the witnesses checked to preserve it as a component.
For 28 false double the sum. This is independence on a projection, with
the remaining coordinates allowed to vary. The
[Lean proof](../../lean/TopologyByExample/Theorems/ProjectionFree.lean)
supplies its own witnesses, which need not be the first ones printed by the program.

## Reproduction

From the repository root run

```sh
uv run python notes/independent-projection/count.py
uv run python notes/independent-projection/constructions.py --check-projection
```

The checked input trees at `26232392f` are `56a8049e2b` for content,
`6adc878dfc` for Lean and `fc0019d423` for the Python package.
The first program prints every forbidden pattern in both theories.
It recursively partitions the cube. A contradictory set of choices gives
a rejected box and a minimised unsatisfiable core. In a second SAT solver
each projected literal has its own switch. Disabling both signs of a free
coordinate tests whether one common choice of auxiliary values works for
all its settings. Success accepts the whole box. Otherwise branch on a
free coordinate from the conflict. The rejected cores give an exact CNF
for the projection. Resolution and subsumption give its prime implicates.
An independent model count of this CNF must match the box count.

The second program also tests the constructed family against every
projected clause under the hypothesis used in its proof. It separately
tests the unconditional subfamily against the stronger CH projection.
Both tests pass. These are consistency checks on the calculation. The
lower bound rests on the topological arguments in the construction note.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
