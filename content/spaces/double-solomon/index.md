---
name: Double of Solomon’s scattered space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ScatteredDoubleSolomon.Space
  module: TopologyByExample.Spaces.ScatteredDoubleSolomon
forms:
  subject: the double of Solomon’s scattered space
---
## Definition

Let $S$ be [Solomon’s scattered space](../solomon-scattered/index.md), with continuous height $h:S\to(0,1]$ and apex $o$. Set $d(x)=\max(h(x)-1/2,0)$. Take the subspace of $S\times\mathbb R$ consisting of all $(x,0)$ and $(x,d(x))$ for $x\in S$.

## Description

Each graph is a closed copy of $S$. Their union is [scattered](scattered.md) and [completely regular](completely-regular.md). The two lifts of $o$ admit [no clopen separation](totally-separated.md). A closed copy of $S$ also witnesses failure of [normality](normal.md) and [countable metacompactness](countably-metacompact.md).
