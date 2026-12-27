# The Euler obstruction for the contracted Higman orders

The forty [contracted diagrams](higman-fixed.md) have
[Higman's group](higman-groups.md) as their fundamental group.
Their Euler characteristic is three. Any path-connected finite
aspherical T₀ space with this fundamental group has Euler
characteristic one. Thus none of the forty spaces is aspherical.

## A common calculation of Euler characteristic

For a finite order, assign an integer to each point so that the
sum on every principal upper set is one. Induction from the top
shows uniqueness. The sum over all points gives the Euler
characteristic by the upper height formula.

The 298 old points lose one edge and its two endpoints and gain
a new minimum, leaving 296 points. For a retained old point its
upper set is unchanged, since the three removed points form a
lower set and new minima lie below old points. Thus a single
table works at all retained old points. The values at the two
wedge vertices are −7, and at the other old points they are
1 or −1. Give the new minimum weight 2. Checking its upper sum
in each of the forty orders completes the verification of the
table. Each total is three.

## Comparison with an aspherical model

For a path-connected finite aspherical T₀ space the acyclic
universal cover identifies its rational homology with the group
homology of its fundamental group. Two such spaces with isomorphic
fundamental groups therefore have equal Betti numbers in each
degree. Sum up to the larger cardinality of the two spaces, a
common bound for the Euler formulas.

The [finite aspherical model](../../lean/TopologyByExample/Spaces/HigmanAspherical.lean)
for Higman's group has 161 points and Euler characteristic one.
The comparison proves the obstruction without needing to compute
any higher homotopy group of the contractions.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
