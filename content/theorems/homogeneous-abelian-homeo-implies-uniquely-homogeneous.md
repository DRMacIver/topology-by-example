---
name: Homogeneous spaces with an abelian homeomorphism group are uniquely homogeneous
kind: implication
hypotheses:
- homogeneous
- abelian-homeomorphism-group
conclusion: uniquely-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.homogeneous_abelian_uniquelyHomogeneous
---
## Statement

Every [homogeneous](../properties/homogeneous.md) space with an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md) is [uniquely homogeneous](../properties/uniquely-homogeneous.md).

## Proof

If $h_1(x) = h_2(x)$, then $k = h_2^{-1} \circ h_1$ fixes $x$. For any $z \in X$, homogeneity yields an autohomeomorphism $g$ with $g(x) = z$, and commutativity gives $k(z) = k(g(x)) = g(k(x)) = g(x) = z$, so $h_1 = h_2$. $\blacksquare$
