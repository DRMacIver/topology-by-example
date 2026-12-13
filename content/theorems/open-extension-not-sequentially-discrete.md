---
name: The open extension of a nonempty space is not sequentially discrete
kind: transfer
operator: open-extension
clauses:
  - [~result.sequentially-discrete]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_sequentiallyDiscreteSpace
---
## Statement

If $X$ is nonempty, then $X^{\triangledown}$ is not [sequentially discrete](../properties/sequentially-discrete.md).

## Proof

Write $p$ for the added point of $X^{\triangledown}$, and choose $x \in X$, which is possible since $X$ is nonempty. Because $X^{\triangledown}$ is the only open neighbourhood of $p$, the constant sequence $(x)$ converges to $p$, yet $x \ne p$, so the sequence is not eventually equal to its limit. $\blacksquare$

The nonemptiness condition is needed: the open extension of the empty space is a one-point space, which is sequentially discrete.
