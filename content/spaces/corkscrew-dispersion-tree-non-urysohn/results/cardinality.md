---
name: Cardinality
status: lean
lean: TopologyByExample.DispersionCardinality.dispersionTree_card
order: 10
---
## Statement

The tree has cardinality $\aleph_1$.

## Proof

The [deleted Tychonoff plank](../../deleted-tychonoff-plank/results/cardinality.md) has cardinality $\aleph_1$. Every node has a countable choice of stage-zero ancestor and a finite list of labels, each label consisting of an integer and a point of the plank. There are at most $\aleph_1$ such descriptions, and the apex adds just one point.

Conversely, fixing a stage-zero ancestor and an integer, the children indexed by the plank already number $\aleph_1$.
