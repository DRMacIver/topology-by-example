---
name: A cardinal bound for normal subspaces of extremally disconnected spaces
kind: general
concerns:
  properties: [countably-compact, normal, t2, extremally-disconnected]
status: lean
lean: TopologyByExample.ExtremalTree.power_p_le_of_extremallyDisconnected
---
## Statement

Let $K$ be an infinite [countably compact](../properties/countably-compact.md)
[normal](../properties/normal.md) subspace of an
[extremally disconnected](../properties/extremally-disconnected.md)
Hausdorff space $X$. Then
$$
|K|\ge 2^{\mathfrak p},
$$
where $\mathfrak p$ is the
[pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md).
No regularity or normality assumption on $X$ is needed.

## Proof

As in the [construction of disjoint open sets](discrete-continuum-in-countably-compact-subsets.md),
take points $x_n\in K$ in pairwise disjoint open sets $U_n$ of $X$.
For disjoint sets of indices the corresponding unions of open sets
have disjoint closures by extremal disconnectedness. Thus the sets of
terms of $(x_n)$ on those indices have disjoint closures in $K$.

Apply the [cardinal bound from small $Q$-sets](small-q-sets-and-normal-spaces.md)
with $\kappa=\mathfrak p$, using the
[$Q$-set property below $\mathfrak p$](q-sets-below-pseudointersection.md).
The inequalities $\aleph_0\le\mathfrak p\le\mathfrak c$ are shown in the proof of the
[bound for normal subspaces of F-spaces](countably-compact-normal-subspaces-of-f-spaces.md).
$\blacksquare$
