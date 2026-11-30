---
name: The open extension of a nonempty space is not totally separated
kind: transfer
operator: open-extension
clauses:
  - [~result.totally-separated]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.OpenExtension.not_totallySeparatedSpace
---
## Statement

If $X$ is nonempty, then $X^{\triangledown}$ is not [totally separated](../properties/totally-separated.md).

## Proof

Choose $x \in X$. A clopen set containing $p$ is open, so it is $X^{\triangledown}$ and contains $x$. A clopen set containing $x$ but not $p$ would have a clopen complement containing $p$ but not $x$. So no clopen set separates $p$ from $x$. $\blacksquare$
