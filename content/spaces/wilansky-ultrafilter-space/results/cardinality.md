---
name: Cardinality
status: lean
lean: TopologyByExample.DispersionCardinality.wilansky_card
order: 10
---
## Statement

Wilansky’s ultrafilter space has cardinality $2^{\mathfrak{c}}$.

## Proof

The free ultrafilters on $\mathbb{N}$ are precisely the points of the [Stone–Čech remainder of the naturals](../../stone-cech-remainder/results/cardinality.md), which has cardinality $2^{\mathfrak{c}}$. Each free ultrafilter contributes countably many points to Wilansky’s space. The remaining points form a countable set, so the cardinality is $\aleph_0\cdot 2^{\mathfrak{c}}+\aleph_0=2^{\mathfrak{c}}$.
