---
name: 'Coherent row fan'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨TopologyByExample.CoherentFan.q⟩"}
lean:
  type: TopologyByExample.CoherentFan
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
forms:
  subject: 'the coherent row fan'
---
## Definition

Adjoin $q$ to $\mathbb N\times\mathbb N$. A basic neighbourhood of a grid point consists of the point and all rows $\{i\}\times\mathbb N$ with $i\ge n$, for some $n$. A basic neighbourhood of $q$ consists of $q$ and all $(i,j)$ with $i+j\ge n$.

## Description

This [compact](compact.md), [first countable](first-countable.md) space fails [local compactness](locally-compact.md). The [compact subsets](coherent.md) are exactly those containing $q$ or meeting each row in a finite set.
