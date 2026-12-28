# A cell-like map raising covering dimension

Pol's Problem 5 asks for a continuous surjection from a compact
metrizable space of dimension at most two onto an infinite-dimensional
compact metrizable space, with every fibre cell-like. The proof of
`CellLike.dimension_raising` gives exact source dimension d for any
finite d ≥ 2. The case d = 2 gives TBE-OP-0087.

A fibre is cell-like here in the following concrete sense. It embeds
in the Hilbert cube as a nonempty compact set, and its inclusion into
each open neighbourhood in that cube is homotopic there to a constant.

## Sources

The positive result is due to J. Dydak and J. J. Walsh, *Infinite
dimensional compacta having cohomological dimension two*, Topology
32 (1993), 93–104, [DOI](https://doi.org/10.1016/0040-9383(93)90040-3),
together with the resolution theorem. The account of this result in
[A. N. Dranishnikov's survey](https://arxiv.org/abs/math/0501523),
especially §§5, 7 and 8, was checked. The full Dydak–Walsh article was
unavailable. This proof reconstructs the argument for the map itself.
The other sources checked were [H. Miller's papers](https://math.mit.edu/~hrm/papers/papers.html)
on the Sullivan conjecture, Annals of Mathematics 120 (1984), 39–87
and correction 121 (1985), 605–609, and on Massey–Peterson towers,
Lecture Notes in Mathematics 1051 (1984), 401–417.

## From the obstruction to two inverse limits

The modules in [CellLike](../../lean/TopologyByExample/Theorems/CellLike)
first give examples with arbitrarily large finite lower bounds on
the dimension of the target. Here is a guide to the construction.

1. For a sphere of dimension m ≥ 2, a tower built from normalized
   cochains and cohomology operations gives an obstruction which
   persists through the extension steps. The calculations with
   classifiers, primitive operations and stable resolutions give
   exactly the filling and restriction properties used here.
   The local fibres of the resolution are built from classifiers of
   integral two-cocycles. Miller's argument for the cohomology of
   infinite real projective space shows that the tower does not detect
   the classifier of a group of order two in degree one. Successive
   extensions extend this to the dyadic torsion group, and the sequence
   from the integers through the dyadic rationals to that group extends
   it to integral two-cocycles.
2. Integral fillings of triangles and compatibility over tetrahedra
   produce two bonding maps. One acts on the full polyhedra and
   preserves the obstruction. The other acts on the two-skeleta.
   Subdivision makes the comparison as fine as required. See
   [EssentialStage](../../lean/TopologyByExample/Theorems/CellLike/EssentialStage.lean)
   for the iteration.
3. The full stages carry compatible finite open covers pulled back from
   positive coordinates of a sphere map. A shrinking of multiplicity
   at most m would give a labelling contradicting the obstruction.
   Compactness transfers any such shrinking of the limit to a finite
   stage. In the other tower the skeleta have covering dimension at
   most two, which passes to their limit. These two arguments are in
   [LimitLower](../../lean/TopologyByExample/Theorems/CellLike/LimitLower.lean)
   and [LimitUpper](../../lean/TopologyByExample/Theorems/CellLike/LimitUpper.lean).

4. Relate a skeletal point x to a full point y when x lies in every
   closed star whose vertex has sufficiently large y-coordinate.
   Each of the two sections is nonempty and closed. The two bonding
   maps preserve this relation. Taking inverse limits gives a closed
   relation with both projections onto. At a fixed stage two possible
   full partners for a skeletal thread are arbitrarily close, by the
   mesh estimate and nonexpansion. Consequently this is the graph of a
   continuous surjection. See [ThreadMap](../../lean/TopologyByExample/Theorems/CellLike/ThreadMap.lean).
5. Over a fixed thread in the target, the maps between successive
   sections contract in the earlier sections. This uses the third
   skeleton during contraction. Embed all the stages in Hilbert
   cubes. The embedded fibre is the decreasing intersection of compact
   sets imposing only finite initial segments of the thread conditions.
   An open neighbourhood contains one of these sets. Use the contraction
   at the next stage to contract the required prefix, and contract
   all the free tail coordinates linearly at the same time. This is
   the neighbourhood contraction in [CellLikeLimit](../../lean/TopologyByExample/Theorems/CellLike/CellLikeLimit.lean).

## An infinite-dimensional target

Choose countably many of these maps with unbounded lower bounds on
the target dimension. Include the identity on a d-cube as an extra
summand and take one-point compactifications of the two topological
sums. Send the added point to the added point. Its fibre is a singleton,
while all the other fibres retain their original homeomorphism types.
Each summand is closed in its compactification. The source has dimension
at most d and contains the d-cube, and the target has no finite upper
bound. The concluding argument is in
[DimensionRaising](../../lean/TopologyByExample/Theorems/CellLike/DimensionRaising.lean).

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
