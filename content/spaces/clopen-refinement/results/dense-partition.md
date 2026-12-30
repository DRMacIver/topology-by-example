---
name: A partition into dense sets of every label
order: 4
status: lean
lean: TopologyByExample.ClopenRefinement.dense_partition
---
## Statement

For every infinite $L$ the space $X$ admits a partition $(D_u)_{u\in L}$
into dense sets.

## Proof

Take $D_u=\{x:\ell(x)=u\}$. Each point has exactly one label. Every
nonempty open set [contains a cylinder, and every cylinder realises
every label](finite-prescriptions.md). Thus each $D_u$ is dense. $\blacksquare$
