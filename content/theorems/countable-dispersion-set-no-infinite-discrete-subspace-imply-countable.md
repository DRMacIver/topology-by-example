---
name: Countable dispersion sets in spaces with no infinite discrete subspace
kind: implication
hypotheses: [has-countable-dispersion-set, no-infinite-discrete-subspace]
conclusion: countable
status: lean
lean: TopologyByExample.HasCountableDispersionSet.countable_of_noInfiniteDiscreteSubspace
---
## Statement

A space with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [countable](../properties/countable.md).

## Proof

Choose a countable dispersion set $D$ in $X$. The complement $X\setminus D$
is totally disconnected and hence
[finite](no-infinite-discrete-subspace-finite-totally-disconnected-subspaces.md).
Thus $X$ is the union of a countable set and a finite set. $\blacksquare$
