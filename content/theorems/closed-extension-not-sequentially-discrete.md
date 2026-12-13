---
name: The closed extension of a nonempty space is not sequentially discrete
kind: transfer
operator: closed-extension
clauses:
  - [~result.sequentially-discrete]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ClosedExtension.not_sequentiallyDiscreteSpace
---
## Statement

If $X$ is nonempty, then $X^+$ is not [sequentially discrete](../properties/sequentially-discrete.md).

## Proof

Write $p$ for the added point of $X^+$, and choose $x \in X$, which is possible since $X$ is nonempty. Every nonempty open subset of $X^+$ contains $p$, so every open neighbourhood of $x$ contains $p$. Thus the constant sequence $(p)$ converges to $x$, yet $p \ne x$, so the sequence is not eventually equal to its limit. $\blacksquare$

The nonemptiness condition is needed: the closed extension of the empty space is a one-point space, which is sequentially discrete.
