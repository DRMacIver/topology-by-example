---
name: T₀ spaces with a dispersion point have the homeomorphism fixed-point property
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

If the space is $T_1$, then
[every homeomorphism has a fixed point](t1-dispersion-implies-hfpp.md). Otherwise choose a nonclosed singleton $\{a\}$ and a point $b\ne a$ in its
closure. Every neighbourhood of $b$ contains $a$, so $\{a,b\}$ is
connected and does not lie in the complement of a dispersion point.
Every dispersion point is therefore one of $a,b$.

A homeomorphism permutes the dispersion points, since deleting
corresponding points gives homeomorphic subspaces. If it moved a
dispersion point, both $a$ and $b$ would be dispersion points and
it would interchange them. It would follow that $a$ also lies in
the closure of $\{b\}$, contrary to $T_0$. $\blacksquare$
