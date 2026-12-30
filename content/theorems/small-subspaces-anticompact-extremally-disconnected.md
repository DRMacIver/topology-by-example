---
name: Small subspaces of extremally disconnected compacta are anticompact
kind: general
concerns: {properties: [anticompact, compact, t2, extremally-disconnected]}
status: lean
lean: TopologyByExample.SpreadClosure.small_anticompact
---
## Statement

Every subspace of cardinality at most $\mathfrak c$ of a compact
Hausdorff extremally disconnected space is
[anticompact](../properties/anticompact.md).

## Proof

A compact subset of the subspace is compact in the ambient space,
hence closed there. If infinite, it contains all its accumulation points. There
are [at least $2^{\mathfrak c}$ of these](spread-functions-dense-subspaces.md)
by the first part of the spread function argument, which uses no
weight bound. This contradicts the cardinality bound. $\blacksquare$
