---
name: 'Cut-point spaces are $T_D$'
kind: implication
hypotheses: [cut-point-space]
conclusion: t-d
status: lean
lean: TopologyByExample.CutPointSpace.td
---
## Statement

Every [cut-point space](../properties/cut-point-space.md) is
[$T_D$](../properties/t-d.md).

## Proof

Every singleton is [open or closed](cut-point-space-open-or-closed.md).
In either case it is locally closed. $\blacksquare$
