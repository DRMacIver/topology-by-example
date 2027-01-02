---
value: false
status: lean
lean: TopologyByExample.Alpha.TransversalStars.not_partial
---
Take the stars $S_v$ for all $v\in T$, listed without repetitions.
They are disjoint countably infinite sets converging to the root.

*Every thinning admits a convergent partial transversal.* Retain
infinitely many children at each vertex. Starting at the root,
choose a retained child of the current vertex at each step. These
choices form a branch, so they converge to the root and meet
infinitely many of the thinned stars.

*No set converging to the root meets infinitely many stars in infinite
sets.* Such a set lies, apart from the root, in a
[finite union of stars and branches](results/convergence.md).
Each branch supplies at most one word per star. Only the finitely
many stars in the cover can contribute infinite intersections.
Thus both alternatives of the [partial dichotomy](../../properties/partial-transversal-dichotomy.md)
fail. $\blacksquare$
