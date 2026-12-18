# How independent are the 32 properties?

The numbering follows the [signed list of properties](../../content/profile-families/independent-projection.md), starting at one.
There are $2^{32}=4,294,967,296$ total assignments.

**The current ZFC bounds are 0.78830% to 50.92678%.** Lean proves the
constructions and restrictions. External calculations count the distinct
profiles realised by those constructions and the assignments left after
applying those restrictions.

| Assumptions | At least | At most |
| --- | ---: | ---: |
| ZFC | 33,857,152 (0.78830%) | 2,187,288,576 (50.92678%) |
| ZFC + CH | 33,857,152 (0.78830%) | 1,552,120,832 (36.13813%) |
| ZFC + $\neg$CH | 45,227,056 (1.05302%) | 2,187,288,576 (50.92678%) |

The [proof guide](formalisation/research.md) links the Lean theorems.
All 51 terms in the [construction table](constructions.md) have witnesses.
The 49 unconditional terms suffice for the first two lower bounds.
The other two use only $\aleph_1<\mathfrak c$ in addition to ZFC.

Two features help explain the gap. First, **93.45% of the exclusions**
from the 25 ZFC restrictions already follow from clauses with at most
four coordinates. Second, **all assignments on 17 of the properties occur**.
The first observation measures the contribution of short clauses among
the known restrictions. Neither result controls how many further
restrictions might appear at larger widths.

The upper bounds are exact counts for the projected theories.
The CH count bounds how many
individual assignments could have ZFC existence proofs, assuming
consistency. The larger upper bound applies to existence in *some* model.
The interval between the bounds remains wide.

## How much do long clauses do?

On the initial checkout at `7f72b9b9f` there were no restrictions in the
ZFC projection, including restrictions via auxiliary properties.
After the ten implications and three sum equivalences at `26232392f`,
the projection gives the following counts. Repeating the calculation after
merging `c01e46f48` and again with the catalogue changes through `ff7ade376`
gives the same projection. Width counts the original coordinates in a minimal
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

[ProjectionSharp](../../lean/TopologyByExample/Theorems/ProjectionSharp.lean)
supplies witnesses after deleting any one entry in any of those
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

## A projection with every assignment realised

**All $2^{17}$ assignments** on 2, 6, 8, 9, 10, 12, 15, 16, 19,
21, 22, 23, 25, 27, 28, 29 and 31 occur in ZFC. The
[proof](../../lean/TopologyByExample/Theorems/ProjectionFree.lean)
uses a space for each of the 16 coordinates other than 28 that
reverses just that answer. Add the desired summands. For 28 true start
with the unit interval and use the witnesses checked to preserve it as
a component. For 28 false double the sum. This is independence on a
projection, with the remaining coordinates allowed to vary.

## Reproduction

After building the Lean library, check the input declarations and inspect
the counts separately from the repository root.

```sh
uv run python -m topology_by_example.catalogue profile-families
uv run tools/profile_dag.py families --verbose
```

The calculations used the catalogue and Python code at `6e9bf52fb`
(content tree `8409c34ed5`, package tree `1e35d78271`).
The first command checks the 32 property definitions, the combination rule
and each of the 51 inputs. The second counts distinct unions of changes
and lists every input with its hypothesis and proof. The regular bounds
snapshot also uses these families. No construction count runs as part
of the Lean build or catalogue check.

For the width table, the optional research command
`uv run python notes/independent-projection/count.py` prints every
forbidden pattern in the two projected theories.
It recursively partitions the cube. A contradictory set of choices gives
a rejected box and a minimised unsatisfiable core. In a second SAT solver
each projected literal has its own switch. Disabling both signs of a free
coordinate tests whether one common choice of auxiliary values works for
all its settings. Success accepts the whole box. Otherwise branch on a
free coordinate from the conflict. The rejected cores give an exact CNF
for the projection. Resolution and subsumption give its prime implicates.
An independent model count of this CNF must match the box count.

For each forbidden pattern the program also checks that no union of
the applicable terms witnesses it. It tests the 49 unconditional terms
against the CH restrictions and all 51 against the ZFC restrictions.
This requires only one partial-profile query per clause.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
