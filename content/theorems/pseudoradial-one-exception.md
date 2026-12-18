---
name: Pseudoradiality with at most one nonisolated point
kind: general
concerns:
  properties: [pseudoradial, radial]
status: lean
lean: TopologyByExample.radial_of_single_exception
---
## Statement

If $X$ is [pseudoradial](../properties/pseudoradial.md) and every point
other than a fixed point $p$ is isolated, then $X$ is [radial](../properties/radial.md).

## Proof

Take $x\in\overline A$. If $x\in A$, use the constant sequence at $x$.
Otherwise $x=p$ and $p$ is the only point of $\overline A\setminus A$.
Since $A$ is not closed, some transfinite sequence in $A$ has a limit
outside $A$. That limit must be $p$. $\blacksquare$
