---
name: "The nonisolated part of a σ-discrete $T_D$ space"
kind: general
concerns: {properties: [sigma-discrete, t-d, has-isolated-point]}
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.isMeagre_nonisolated
---
## Statement

The set of nonisolated points of a [σ-discrete](../properties/sigma-discrete.md) [$T_D$](../properties/t-d.md) space
is meagre.

## Proof

Intersect each layer of a countable discrete cover with the
set of nonisolated points. Each intersection is
[nowhere dense](t-d-discrete-nonisolated-nowhere-dense.md). $\blacksquare$
