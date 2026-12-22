---
name: Artinian spaces with a countable dispersion set are countable
kind: implication
hypotheses: [artinian, has-countable-dispersion-set]
conclusion: countable
status: lean
lean: TopologyByExample.ArtinianSpace.countable_of_dispersionSet
---
## Statement

Every [Artinian](../properties/artinian.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is countable.

## Proof

Let $D$ be a countable dispersion set in $X$. The subspace $X\setminus D$
is totally disconnected, so it is [T₁](totally-disconnected-implies-t1.md).
It has a [finite dense subset](artinian-subsets-have-finite-cofinal-sets.md),
which must be closed and hence equal to $X\setminus D$. Thus $X$ is the union
of a countable set and a finite set. $\blacksquare$
