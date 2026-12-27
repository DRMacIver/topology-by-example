---
name: Realising a retraction of finite orders
kind: general
concerns: {properties: [cw-complex, aspherical, torsion-free-homology]}
status: lean
lean: TopologyByExample.McCord.Realization.map_leftInverse
---
## Statement

Let $s:P\to Q$ and $p:Q\to P$ be monotone maps of finite partially
ordered sets with $p\circ s=\mathrm{id}_P$. Then
$|p|\circ|s|=\mathrm{id}_{|P|}$ on the geometric realisations of
the order complexes.

## Proof

Use [preservation of composition](order-complex-composition.md).
Each fibre of the identity on $P$ consists of its sole preimage,
so realising the identity leaves the weights unchanged. $\blacksquare$
