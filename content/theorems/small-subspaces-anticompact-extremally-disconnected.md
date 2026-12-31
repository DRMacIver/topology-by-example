---
name: 'Subspaces of cardinality at most $\mathfrak c$ of extremally disconnected compact Hausdorff spaces are anticompact'
kind: general
concerns: {properties: [anticompact, compact, t2, extremally-disconnected]}
status: lean
lean: TopologyByExample.SpreadClosure.small_anticompact
---
## Statement

Every subspace of cardinality at most $\mathfrak c$ of a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) [extremally disconnected](../properties/extremally-disconnected.md)
space is [anticompact](../properties/anticompact.md).

## Proof

A compact subset of the subspace is compact in the ambient space,
hence closed there. If infinite, it contains all its accumulation points. There
are [at least $2^{\mathfrak c}$ of these](spread-functions-dense-subspaces.md)
by the first part of the spread function argument, which uses no
weight bound. This contradicts the cardinality bound. $\blacksquare$
