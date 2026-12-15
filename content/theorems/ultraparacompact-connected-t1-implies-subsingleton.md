---
name: Connected T₁ ultraparacompact spaces have at most one point
kind: implication
hypotheses: [ultraparacompact, connected, t1]
conclusion: subsingleton
status: lean
lean: TopologyByExample.SatV1.subsingleton_of_ultraparacompact_preconnected
---
## Statement

A [connected](../properties/connected.md) [T₁](../properties/t1.md)
[ultraparacompact](../properties/ultraparacompact.md) space has at most one point. Equivalently, an ultraparacompact
T₁ space with at least two points is disconnected.

## Proof

Suppose $x\ne y$. The sets $X\setminus\{x\}$ and $X\setminus\{y\}$ are open and cover $X$. Let $\mathcal V$ be a pairwise
disjoint open refinement and $v\in\mathcal V$ the member containing $x$. The complement of $v$ is the union of the other
members, which are open, so $v$ is clopen. By connectedness $v=X$, and then $v$ lies in neither $X\setminus\{x\}$ nor
$X\setminus\{y\}$, since it contains both $x$ and $y$. This contradicts the refinement property. $\blacksquare$
