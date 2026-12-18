---
name: Separation in private stars of nonempty spaces
kind: transfer
operator: private-star
conditions: [arg1.nonempty]
clauses:
  - [result.has-isolated-point]
  - [~result.hyperconnected]
  - [~result.t1]
  - [~result.normal]
  - [~result.ultraconnected]
status: lean
lean: TopologyByExample.PrivateStar.not_normal
lean_proof: >-
  ⟨inferInstance, TopologyByExample.PrivateStar.not_hyperconnected,
  TopologyByExample.PrivateStar.not_t1, TopologyByExample.PrivateStar.not_normal,
  TopologyByExample.PrivateStar.not_ultraconnected⟩
---
## Statement

For nonempty $X$, the [private star](../operators/private-star.md)
has isolated points and is neither hyperconnected nor ultraconnected.
It fails both $T_1$ and normality.

## Proof

Choose $x\in X$. Its leaves have disjoint open singletons, but
every neighbourhood of $x$ contains both leaves. The nonempty
closed sets $X$ and $\{r\}$ are disjoint, yet every neighbourhood
of either contains $x_1$. $\blacksquare$
