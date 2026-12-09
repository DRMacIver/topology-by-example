---
name: Countable power preserves having a closed point
kind: transfer
operator: countable-power
clauses:
  - [~arg1.has-closed-point, result.has-closed-point]
status: lean
lean: TopologyByExample.countablePower_hasClosedPoint
---
## Statement

If $X$ [has a closed point](../properties/has-closed-point.md), then so does the countable power $X^{\mathbb{N}}$.

## Proof

If $\{x\}$ is closed in $X$, then the constant sequence $(x, x, \dots)$ is the intersection $\bigcap_{n \in \mathbb{N}} \pi_n^{-1}(\{x\})$ of closed preimages under the coordinate projections, hence forms a closed singleton in $X^{\mathbb{N}}$. $\blacksquare$
