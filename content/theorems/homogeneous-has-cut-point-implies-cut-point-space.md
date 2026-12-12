---
name: A homogeneous space with a cut point is a cut-point space
kind: implication
hypotheses: [homogeneous, has-cut-point]
conclusion: cut-point-space
status: lean
lean: TopologyByExample.HasCutPoint.cutPointSpace
---
## Statement

Every [homogeneous](../properties/homogeneous.md) space with a [cut point](../properties/has-cut-point.md)
is a [cut-point space](../properties/cut-point-space.md).

## Proof

Let $p$ be a cut point of $X$. For any $q \in X$, a homeomorphism of $X$
taking $p$ to $q$ restricts to a homeomorphism from $X \setminus \{p\}$ to
$X \setminus \{q\}$. The first subspace is disconnected, so the second is too. $\blacksquare$
