# Realizing the 21 common coordinates in ZFC

The [original argument](../full-cubes/core-cube.md) asks for all the sign
patterns on the [common properties](../full-cubes/bounds/projection42.json).
There are two useful strengthenings. The witnesses can all be path connected
and $T_0$. One can choose the other twenty signs and any integer Euler
characteristic with finite total rational homology. In particular the
choices $0$ and $1$ give either answer to the last homological question.

The declarations **CoreCube.full** and **CoreCube.prescribe** in
[Cube.lean](../../lean/TopologyByExample/Theorems/CoreCube/Cube.lean)
quantify over the signs. The proof needs no additional set theory.
Here is the construction used for these statements. Some intermediate
constructions in the original argument can be avoided.

## The homotopy type

[CoreHomotopy](../../lean/TopologyByExample/Theorems/CoreHomotopy/Cube.lean)
uses countable path-connected $T_0$ Alexandrov spaces. To join two models,
first give each a new open point specializing to a chosen old point, by
adjoining just that point in the open layer of a Sierpiński product.
Projection is a homotopy equivalence. Take the coordinate axes through
the two new points in the product of the enlarged spaces. Both axes
are open in their union and their intersection is a singleton.

The fundamental group is a free product. The normal form theorem detects
torsion, and the retractions detect failure of finite generation. Positive
degree homology splits by Mayer–Vietoris. Asphericity passes to retracts,
and the open wedge theorem supplies the converse. Thus the six signs
other than Euler characteristic combine by conjunction. Reduced Euler
characteristics add.

Use the following models when the indicated condition should fail.
Each has the other five conditions.

| Condition | Model |
| --- | --- |
| Asphericity | Finite sphere in dimension two |
| Finite generation of the fundamental group | Two-sided chain of Higman models |
| Torsion-freeness of the fundamental group | SmallInduced |
| Finite generation of homology | PeriodicDouble |
| Torsion-freeness of homology | The finite order underlying CWDegree |
| Vanishing first homology | Four-point circle |

A point suffices when all six conditions are required. Copies of the
aspherical homology two-sphere and three-sphere change the Euler
characteristic by $+1$ and $-1$ while preserving all six signs.

## Fourteen further choices

[CoreCube.within_type](../../lean/TopologyByExample/Theorems/CoreCube/Realization.lean)
starts with *any* such Alexandrov model $F$. It constructs a space homotopy
equivalent to $F$.

**Base.** Take a time interval $[0,4]$ or $[0,\infty)$ with fibre
$F\times\mathbb Z^2$, using the topology of lower sets on the integer grid.
The grid contracts by comparison with the coordinatewise maximum with the
origin. To obtain a cut point, keep only one fixed vertex after time $3$.
Otherwise the whole fibre persists. In this case a cap on one integer
coordinate can miss any given point, with connected dense image even
after that point is deleted.

Optionally duplicate the fibre at time zero using the open layer of a
Sierpiński product. This preserves the homotopy type. The ordinary part
retracts by scaling time to zero. Continuous real functions are constant
on each fibre and the fixed vertex gives a continuous section. Boundedness
of the interval therefore decides pseudocompactness. The open duplicate
defeats cozero complementation for the time function, since its positive
set forces a disjoint cozero function to vanish everywhere by continuity
along the section. Without the duplicate, each nonempty open set projects
onto a set with nonempty relative interior and a cozero complement on the
time interval pulls back.

The [base](../../lean/TopologyByExample/Theorems/CoreBase/Realization.lean)
is second countable, countable-dimensional and $\sigma$-compact.
Mark every point at a rational time, including two distinguished points
at times $1$ and $2$. These countably many marks determine an automorphism.
Fixing them preserves the time map by density. Rational times approaching
an unmarked point at its own vertex force a specialization in the vertex
coordinates, and the inverse gives equality.

**Two attachments.** At the first distinguished point attach a space $S$
which determines the five homeomorphism group coordinates. At the second
attach a rigid space $T$ which determines the four covering and dimension
coordinates. Every neighbourhood of an attached point must contain its
site. Both attachments are closed and embedded. Neither admits an infinite
sequence of strict specialization steps.

* [CoreSymmetry](../../lean/TopologyByExample/Theorems/CoreSymmetry/Features.lean)
  realizes a group with continuous multiplication using finite chains
  over its elements. Their lengths code a dense sequence of multipliers,
  and their incidences force every symmetry to be a left translation.
  The compact-open topology recovers the topology of the group. The
  four factors that witness failures are the discrete symmetric group on
  three letters, a countable product of groups of order two, the discrete
  integers and a countable torsion group with discontinuous inversion.
  The last uses the direct sum of cyclic groups of orders $i+2$, with
  neighbourhoods at zero given by $m x_i\le i$ on the least nonnegative
  representatives. To obtain nontrivial stabilizers, adjoin a discrete
  pair. Its swap fixes all the original points and nonidentity translations
  fix both new points.
* [CoreFeatures](../../lean/TopologyByExample/Theorems/CoreFeatures/Existence.lean)
  combines a Hilbert cube, a single ultrafilter space, a subspace of
  Cantor space given by a free ultrafilter and a branch fan to witness
  failure of countable dimension, compact coherence, groupable
  $\omega$-subcovers and $k$-Lindelöfness respectively. Finite chains
  of distinct lengths at countably many dense points give rigidity.
  The positive covering choices supply $\sigma$-compactness and a
  countable $k$-network, respectively.

**Rows.** At each mark adjoin countably many rows. Each is an infinite
ascending specialization chain with a terminal point branching off at
a finite height, distinct across all rows. Neighbourhoods of row points
contain the site and are downward closed on the row. Opens have open
traces on the base and the two attachments. At active marks opens must
contain all sufficiently late rows. The cutoff is either locally uniform
at every point of the base trace or chosen separately at each active mark.

The map sending each new point to its site is continuous and its composite
with the inclusion specializes pointwise to the identity. This preserves
the homotopy type and all real-valued tests. A cut in the one-vertex
part at an irrational time lifts to a cut. In the other case punctures
are connected by using the dense connected base or its puncture.

## Detecting the signs

With all marks active, every nonempty open set contains a full row, but
a compact set meets each row in only finitely many points. Activating only
marks before time $1$ leaves a compact set with interior. Locally uniform
cutoffs yield a countable $\pi$-base. With separate cutoffs, diagonalize
against a proposed countable local $\pi$-base in the active region. For
each test open set pick a fresh active site and raise its cutoff beyond
a row in that test. There are infinitely many available sites in each
nonempty open trace there.

The four properties of $T$ pass back to it from the whole space.
For the forward implications, the rows add only countably many points
to the covers for countable dimension and $\sigma$-compactness.
Failure of the tail rule for a set with open traces can be detected on
a convergent sequence with its limit. For the $k$-network, a compact
set in an open set needs just one cutoff on the relevant sites, with
finitely many exceptional row points. In the pointwise case only finitely
many sites can have occupied rows, by testing with an independently chosen
cutoff at each. In the uniform case use compactness of the projection to
the base. Combine these countably many choices with networks on the base
and the two closed attachments.

Finally, call a point live if it starts an infinite strict specialization
chain. A live point with no two incomparable live successors is exactly
a point on a row spine. Every site has many such successors and unmarked
base points are maximal or branch within the grid. Hence homeomorphisms
preserve the spines and their indices. The branch heights then fix all
rows, and their bottom points determine the sites as greatest strict
predecessors. The two attachments are recovered above their respective
sites after excluding sites and rows. The base and $T$ are fixed pointwise.

Every homeomorphism of $S$ extends by the identity. Restriction is
continuous for the compact-open topology by transporting compact tests
through the embedding. Extension is continuous since each compact test
meets the closed attachment in a compact set and the complement stays
fixed. Thus all five symmetry signs, including nontriviality of every
point stabilizer, are read on $S$.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
