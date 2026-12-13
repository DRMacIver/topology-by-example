---
value: true
status: lean
lean: TopologyByExample.FiniteRSW.cut_two_finiteDimensional
---
For each of the $N$ free coordinates of $R_N$, prescribe whether it is
rational or irrational. The resulting $2^N$ subspaces cover $R_N$ and
are zero-dimensional. Indeed, both the rational and the irrational
parts of the unit interval have clopen bases obtained by cutting at
points of the other part. Each subspace embeds in the product of these
parts with the Cantor coding space, since the omitted coordinates
and the level are constant.

Given a finite open cover of $R_N$, shrink its restriction to each of
these subspaces to a disjoint open cover. This is possible by taking
a countable clopen refinement, subtracting the preceding sets from each
member, then grouping the pieces by their original cover index.
Extend each disjoint family to a disjoint open family in $R_N$ inside
the original cover. For instance, first take open extensions inside
the assigned cover members. Retain in each extension the points whose
distance to its complement is strictly greater than the corresponding
distances for all the other extensions in the family, using distances
truncated at one and assigning one for the empty complement. On the
subspace exactly one distance is positive at each point.

Taking unions by cover index now gives an open shrinking of multiplicity
at most $2^N$, so $R_N$ is finite-dimensional. $\blacksquare$
