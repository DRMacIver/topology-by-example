---
name: Fan of chains of cofinite spaces
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CompactChainFan.Fan TopologyByExample.CompactChainFan.cofiniteEnds
  module: TopologyByExample.Spaces.CompactChainFanCofinite
forms:
  subject: the fan of chains of cofinite spaces
---
## Definition

For $i,n\in\mathbb N$ take blocks $B_{i,n}$, each a copy of the
[cofinite naturals](../cofinite-naturals/index.md). Identify $1$ in
$B_{i,n}$ with $0$ in $B_{i,n+1}$. The union of the blocks for a fixed
$i$ is the *ray* $R_i$. Adjoin one further point $p$, the *tip*.

A set $U$ is open if it has open trace on each block and, when $p\in U$,
for every $i$ there is an $N_i$ with $B_{i,n}\subseteq U$ for all
$n\ge N_i$. These conditions are preserved by arbitrary unions and
finite intersections.

## Description

Each ray together with the tip is [connected](connected.md). The
individual thresholds $N_i$ allow a [locally finite refinement](paracompact.md)
of every open cover, yet the tip has [no compact neighbourhood](weakly-locally-compact.md).
