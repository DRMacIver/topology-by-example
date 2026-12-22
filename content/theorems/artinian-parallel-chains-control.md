---
name: Controlling points by the ends of initial chains
kind: general
concerns: {properties: [has-isolated-point, has-closed-point]}
status: lean
lean: TopologyByExample.MultiMarks.controlled
---
## Statement

Suppose $Y$ has no closed point and admits
[initial chains at all minima](product-parallel-initial-chains.md)
of some common length at least two. Then every point is
[controlled](commuting-marked-indiscrete-fibres.md).

## Proof

Points that are neither isolated nor closed control themselves.
An isolated point $b$ is minimal in the specialisation order with
open sets ordered downwards. The last point $t$ of its initial
chain is neither isolated nor closed. The only isolated point
below $t$ is $b$, since all predecessors lie in the chain. Hence
fixing $t$ forces $b$ to be fixed. $\blacksquare$
