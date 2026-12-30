---
name: A dispersion point forces finiteness in the absence of infinite discrete subspaces
kind: implication
hypotheses: [has-dispersion-point, no-infinite-discrete-subspace]
conclusion: finite
status: lean
lean: TopologyByExample.HasDispersionPoint.finite_of_noInfiniteDiscreteSubspace
---
## Statement

A space with a [dispersion point](../properties/has-dispersion-point.md)
and [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [finite](../properties/finite.md).

## Proof

Let $p$ be a dispersion point of $X$. Then $X\setminus\{p\}$ is totally
disconnected and therefore
[finite](no-infinite-discrete-subspace-finite-totally-disconnected-subspaces.md).
Adding back $p$ gives a finite space. $\blacksquare$
