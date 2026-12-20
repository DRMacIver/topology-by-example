---
name: Unique homogeneity from a trivial point stabilizer
kind: implication
hypotheses: [homogeneous, ~nontrivial-point-stabilizers]
conclusion: uniquely-homogeneous
status: lean
lean: TopologyByExample.PointStabilizers.uniquelyHomogeneous_of_trivial
---
## Statement

Every [homogeneous](../properties/homogeneous.md) space with a
[trivial point stabilizer](../properties/nontrivial-point-stabilizers.md)
is [uniquely homogeneous](../properties/uniquely-homogeneous.md).

## Proof

Choose $x$ with trivial stabilizer. Given $y,z$, homogeneity supplies
homeomorphisms $e$ taking $x$ to $y$ and $f$ taking $y$ to $z$.
If $g$ also takes $y$ to $z$, then $e^{-1}g^{-1}fe$ fixes $x$.
It must be the identity, so $f=g$. $\blacksquare$
