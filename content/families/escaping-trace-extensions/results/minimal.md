---
name: 'Pseudocompactness forces all extra limits'
order: 10
status: lean
lean: TopologyByExample.EscapingTraces.Data.minimal_core
---
## Statement

Every [pseudocompact](../../../properties/pseudocompact.md)
subspace containing $X\sqcup\mathbb N$ equals $Y$.

## Proof

Omitting $z_i$ leaves $F_i$ as a clopen set of isolated
points in the subspace, by [clopenness of $T(i,0)$](tails.md).
The function taking the value $n$ at each $n\in F_i$ and zero
elsewhere is continuous and unbounded. $\blacksquare$
