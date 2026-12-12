---
name: A T₁ space with an isolated point admits an H-space structure
kind: implication
hypotheses: [t1, has-isolated-point]
conclusion: h-space
status: lean
lean: TopologyByExample.admitsHSpace_of_t1_isolated
---
## Statement

Every [T₁](../properties/t1.md) space with an
[isolated point](../properties/has-isolated-point.md) admits an
[H-space structure](../properties/h-space.md).

## Proof

Let $e$ be isolated. Define $xy=x$ if $x\ne e$ and $ey=y$.
The singleton $\{e\}$ is clopen, so this multiplication agrees with
a projection on each of two clopen pieces of the product.
It is therefore continuous, and $e$ is a two-sided identity. $\blacksquare$
