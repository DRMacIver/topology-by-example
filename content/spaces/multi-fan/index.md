---
name: 'Two-limit row fan'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨by constructor!⟩"}
lean:
  type: TopologyByExample.MultiFan
  module: TopologyByExample.Spaces.SparseTwin050
forms:
  subject: 'the two-limit row fan'
---
## Definition

Adjoin $p,q$ to the discrete grid $\mathbb N\times\mathbb N$. A basic neighbourhood of $p$ consists of $p$ and all rows $\{i\}\times\mathbb N$ with $i\ge n$, for some $n$. A basic neighbourhood of $q$ consists of $q$ and all $(i,j)$ with $i+j\ge n$.

## Description

This [compact](compact.md), [first countable](first-countable.md) space fails [local compactness](locally-compact.md). The two limits of the sequence $(i,0)$ give a failure of [coherence](coherent.md).
