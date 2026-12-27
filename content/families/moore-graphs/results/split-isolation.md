---
name: 'Isolation after splitting'
order: 25
status: lean
lean: TopologyByExample.MooreGraphs.Data.split_isolates
---
## Statement

If cutoffs isolate every set of at most $\kappa$ labels,
the same holds in the [split graph](splitting.md).

## Proof

Identify the two copies of each label. The image of a set
of at most $\kappa$ labels still has size at most $\kappa$.
Use a cutoff isolating the image, with its value at each label
assigned to both copies. Every edge incident to the given set
maps to an edge incident to the image. $\blacksquare$
