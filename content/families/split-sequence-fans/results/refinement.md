---
name: 'Refining by tails and singletons'
order: 10
when: [discrete-fibre]
status: lean
lean: TopologyByExample.SplitSequences.Data.refinement
---
## Statement

Suppose $F$ is discrete. Every open cover has an open
refinement consisting of one row tail per tip, one direction
tail per limit, and the singletons of the remaining points.

## Proof

At each special point choose a basic tail inside a
cover member containing that point. All remaining points are
isolated in open cells. Their singletons complete the refinement. $\blacksquare$
