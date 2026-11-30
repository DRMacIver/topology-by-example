---
name: The open extension of a nonempty space is not zero-dimensional
kind: transfer
operator: open-extension
clauses:
  - [~result.zero-dimensional]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_zeroDimensionalSpace
---
## Statement

If $X$ is nonempty, then $X^{\triangledown}$ is not [zero-dimensional](../properties/zero-dimensional.md).

## Proof

Choose $x \in X$. A clopen set containing $x$ is nonempty and closed, so it contains $p$; being open, it is $X^{\triangledown}$. So the clopen neighbourhoods of $x$ do not form a neighbourhood base at $x$: none lies inside the open set $X$. $\blacksquare$
