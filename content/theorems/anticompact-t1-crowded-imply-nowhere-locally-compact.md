---
name: 'Crowded anticompact T₁ spaces are nowhere locally compact'
kind: implication
hypotheses: [t1, anticompact, ~has-isolated-point]
conclusion: nowhere-locally-compact
status: lean
lean: TopologyByExample.RigidTraces.nowhere_compact
---
## Statement

An [anticompact](../properties/anticompact.md) [$T_1$](../properties/t1.md)
space without [isolated points](../properties/has-isolated-point.md)
is [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

If a compact set $K$ had an interior point $x$, then
$K\setminus\{x\}$ would be finite and therefore closed. Removing
it from the interior of $K$ would make $\{x\}$ open. $\blacksquare$
