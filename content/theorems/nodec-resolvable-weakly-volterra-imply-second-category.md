---
name: 'Resolvable weakly Volterra nodec spaces are of second category'
kind: implication
hypotheses: [nodec, resolvable, weakly-volterra]
conclusion: second-category
status: lean
lean: TopologyByExample.NodecSpace.weaklyVolterra_iff
lean_proof: ((TopologyByExample.NodecSpace.weaklyVolterra_iff h1).mp h3).resolve_right (not_not.mpr h2)
---
## Statement

A [resolvable](../properties/resolvable.md), [weakly Volterra](../properties/weakly-volterra.md)
[nodec](../properties/nodec.md) space is of
[second category](../properties/second-category.md).

## Proof

The [criterion for weak Volterra in nodec spaces](nodec-weakly-volterra-criterion.md)
leaves only the second category alternative. $\blacksquare$
