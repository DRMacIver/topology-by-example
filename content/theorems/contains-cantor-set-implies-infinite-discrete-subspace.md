---
name: Cantor sets supply infinite discrete subspaces
kind: implication
hypotheses: [contains-cantor-set]
conclusion: ~no-infinite-discrete-subspace
status: lean
lean: TopologyByExample.ContainsCantorSet.infiniteDiscrete
---
## Statement

A space [containing a Cantor set](../properties/contains-cantor-set.md)
has an [infinite discrete subspace](../properties/no-infinite-discrete-subspace.md).

## Proof

In $\{0,1\}^{\mathbb N}$ take the sequences with exactly one nonzero
term. Prescribing the value $1$ in its position isolates each such
sequence in this infinite family. Its image under an embedding is
again discrete. $\blacksquare$
