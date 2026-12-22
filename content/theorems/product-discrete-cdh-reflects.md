---
name: Countable dense homogeneity passes from countably many copies of a connected space to one copy
kind: transfer
operator: product
conditions: [arg1.nonempty]
clauses:
  - [~arg1.discrete, ~arg1.countable, ~arg2.connected, ~result.countable-dense-homogeneous, arg2.countable-dense-homogeneous]
status: lean
lean: TopologyByExample.HomeoGroups.Copies.cdh_of_prod
lean_proof: "fun _ _ _ _ ↦ TopologyByExample.HomeoGroups.Copies.cdh_of_prod (D := X)"
---
## Statement

Let $D$ be a nonempty [countable](../properties/countable.md)
[discrete](../properties/discrete.md) space and let $X$ be
[connected](../properties/connected.md).
If $D \times X$ is [countable dense homogeneous](../properties/countable-dense-homogeneous.md),
then so is $X$.

## Proof

The empty space satisfies the conclusion, so suppose $X$ is nonempty.
Given countable dense sets $A,B \subseteq X$, the sets $D \times A$ and
$D \times B$ are countable and dense in $D \times X$. Take a homeomorphism
sending the first onto the second. It permutes the copies of $X$, since
these are exactly the connected components. Its restriction from any copy
onto its image copy gives a homeomorphism of $X$ sending $A$ onto $B$.
$\blacksquare$
