---
name: 'Point-countable refinements of a development'
kind: implication
hypotheses: [developable, meta-lindelof]
conclusion: point-countable-base
status: lean
lean: TopologyByExample.HasPointCountableBase.of_developable
---
## Statement

A [developable](../properties/developable.md)
[meta-Lindelöf space](../properties/meta-lindelof.md) has a
[point-countable base](../properties/point-countable-base.md).

## Proof

Refine each cover of a development by a point-countable open
cover. At any point $x$ the members of the refinements containing
$x$ form a countable union of countable families. They form a
local base, since whenever all members of one original cover
containing $x$ lie inside a given neighbourhood, the same holds
for its refinement. $\blacksquare$
