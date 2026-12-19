---
name: Spaces without closed points have countable extent
kind: implication
hypotheses: [~has-closed-point]
conclusion: countable-extent
status: lean
lean: TopologyByExample.DiagonalRoots.extent
---
## Statement

If a space has no [closed point](../properties/has-closed-point.md),
it has [countable extent](../properties/countable-extent.md).

## Proof

Given any nonempty subset $A$, choose $a\in A$. Since $\{a\}$ is not
closed, its closure contains a point $b\ne a$. Every neighbourhood of
$b$ contains $a$, so $b$ is an accumulation point of $A$. $\blacksquare$
