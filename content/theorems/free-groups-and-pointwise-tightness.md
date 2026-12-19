---
name: Lindelöf free groups and countable tightness of the pointwise function space
kind: general
concerns:
  properties: [completely-regular, lindelof, omega-lindelof, countable-tightness]
  operators: [free-topological-group, free-abelian-topological-group, pointwise-function-space]
status: lean
lean: TopologyByExample.MarkovFree.lindelof_groups_and_pointwise
---
## Statement

For a [completely regular](../properties/completely-regular.md) space
$X$ the following are equivalent.

1. Each finite power of $X$ is [Lindelöf](../properties/lindelof.md).
2. The [free topological group](../operators/free-topological-group.md) $F(X)$ is Lindelöf.
3. The [free abelian topological group](../operators/free-abelian-topological-group.md)
   $A(X)$ is Lindelöf.
4. The [pointwise function space](../operators/pointwise-function-space.md)
   $C_p(X,\mathbb R)$ has [countable tightness](../properties/countable-tightness.md).

## Proof

The first condition is equivalent to
[$\omega$-Lindelöfness](omega-lindelof-finite-powers.md) of $X$.
It gives Lindelöfness of both [the free group](free-topological-group-lindelof.md)
and [the free abelian group](free-abelian-topological-group-lindelof.md).
Conversely, continuous real homomorphisms recover countable
$\omega$-subcovers from Lindelöfness of
[$F(X)$](free-topological-group-reflects-omega-lindelof.md) or
[$A(X)$](free-abelian-topological-group-reflects-omega-lindelof.md).
The [Arhangel’skii–Pytkeev theorem](cp-countable-tightness-finite-powers.md)
equates the first and fourth conditions. $\blacksquare$
