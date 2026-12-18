---
name: Scattered rank space with two fibres collapsed
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
  - condition: nontrivial
    status: lean
    lean: instance
lean:
  type: TopologyByExample.Scatter.Double
  module: TopologyByExample.Spaces.ScatterQuotients
forms:
  subject: the scattered rank space with two fibres collapsed
---
## Definition

Take $X=\omega_1\times\mathbb R\times\mathbb R$ with the topology of the
[scattered rank construction](../scattered-rank-single-quotient/index.md).
Write $r$ and $h$ for the first and second projections. For $j=0,1$
collapse the closed fibre $F_j=h^{-1}(\{j\})$ to a point $p_j$, keeping
$p_0$ and $p_1$ distinct. Leave all other points distinct. Give the
resulting space $Z$ the quotient topology and write $q:X\to Z$ for the
quotient map.

## Description

The space is [perfectly normal](perfectly-normal.md) and
[scattered](scattered.md). The points $p_0$ and $p_1$ have
[disjoint open neighbourhoods](t2.md), but [no clopen set separates
them](totally-separated.md).
