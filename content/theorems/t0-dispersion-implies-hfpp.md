---
name: Fixed points in T₀ spaces with a dispersion point
kind: implication
hypotheses: [t0, has-dispersion-point]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.HasDispersionPoint.hfpp_of_t0
---
## Statement

Every [$T_0$ space](../properties/t0.md) with a
[dispersion point](../properties/has-dispersion-point.md) has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

The [$T_1$ case](t1-dispersion-implies-hfpp.md) is known. Otherwise
choose a nonclosed singleton $\{a\}$ and a point $b\ne a$ in its
closure. Every neighbourhood of $b$ contains $a$, so $\{a,b\}$ is
connected. Every dispersion point must therefore be one of $a,b$.

A homeomorphism permutes the dispersion points, since deleting
corresponding points gives homeomorphic subspaces. If it moved a
dispersion point, both $a$ and $b$ would be dispersion points and
it would interchange them. It would follow that $a$ also lies in
the closure of $\{b\}$, contrary to $T_0$. $\blacksquare$
