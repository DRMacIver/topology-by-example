---
name: "The two-pole extension of a nonempty separable space is not countable dense homogeneous"
kind: transfer
operator: two-pole-extension
conditions:
- arg1.nonempty
clauses:
- - ~arg1.separable
  - ~result.countable-dense-homogeneous
status: lean
lean: TopologyByExample.twoPoleExtension_cdh
---
## Statement

Let $X$ be a nonempty [separable](../properties/separable.md) space. Then its [two-pole extension](../operators/two-pole-extension.md) $S(X)$ is [not countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

Let $D$ be a countable dense subset of $X$. Every open set meeting the added points contains all of $X$, so meets $D$ since $X$ is nonempty. Thus $D$ and $D\cup\{p\}$ are both countable and dense, where $p$ is one of the added points.

The two poles are closed, since each has open complement. No point of $X$ is closed, since both poles belong to its closure. Thus $D$ contains no closed point and $D\cup\{p\}$ contains one. No homeomorphism carries the first set onto the second. $\blacksquare$
