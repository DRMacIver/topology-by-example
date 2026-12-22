---
name: Compact connected subsets of sequentially discrete Hausdorff spaces with countable dispersion sets
kind: implication
hypotheses: [t2, sequentially-discrete, has-countable-dispersion-set]
conclusion: punctiform
status: lean
lean: TopologyByExample.DispersionNetwork.punctiform
---
## Statement

Every [sequentially discrete](../properties/sequentially-discrete.md)
[Hausdorff](../properties/t2.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is [punctiform](../properties/punctiform.md).

## Proof

Let $K$ be a compact connected subset. Intersecting a countable dispersion
set with $K$ gives a countable dispersion set in $K$. Thus $K$ is
[second countable](locally-compact-sigma-compact-connected-t2-countable-dispersion-implies-second-countable.md).
If a point of $K$ were not isolated, a decreasing countable neighbourhood
base would yield a sequence of other points converging to it. This contradicts
sequential discreteness. Hence $K$ is discrete and, by connectedness, has at
most one point. $\blacksquare$
