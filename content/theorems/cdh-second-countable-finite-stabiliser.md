---
name: Pointwise stabilisers of finite sets in second-countable CDH spaces
kind: general
concerns:
  properties: [second-countable, countable-dense-homogeneous, discrete, t0, countable-homeomorphism-group]
status: lean
lean: TopologyByExample.HomeoGroups.mk_pointwiseStabilizer_of_secondCountable
---
## Statement

In a non-[discrete](../properties/discrete.md) [second-countable](../properties/second-countable.md) [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space $X$, exactly $2^{\aleph_0}$ homeomorphisms fix any prescribed finite set pointwise.

## Proof

Second countability gives separability, so the [lower bound](cdh-finite-stabiliser-lower-bound.md) applies and $X$ is [$T_0$](separable-cdh-implies-t0.md).

Fix a countable basis $\mathcal{B}$. Record a homeomorphism $h$ by the pairs $(U,V) \in \mathcal{B}^2$ for which $h(U) \subseteq V$. For each basic open $V$, the union of the corresponding sets $U$ is $h^{-1}(V)$ by continuity. Thus the record determines which basic opens contain $h(x)$ for each $x$. The $T_0$ property determines $h(x)$ from these memberships. There are at most $2^{\aleph_0}$ records, giving the upper bound even for the whole group. $\blacksquare$
