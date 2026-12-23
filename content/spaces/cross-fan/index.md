---
name: 'Cross fan'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "⟨by constructor!⟩"}
lean:
  type: TopologyByExample.CrossFan
  module: TopologyByExample.Spaces.CrossFan
forms:
  subject: 'the cross fan'
---
## Definition

Adjoin two points $p,q$ to the discrete grid $\mathbb N\times\mathbb N^{\mathbb N}$. Neighbourhoods of $p$ contain all but finitely many points of each row $\{i\}\times\mathbb N^{\mathbb N}$. Neighbourhoods of $q$ contain all but finitely many points of each column. These are the only requirements at the two points.

## Description

No neighbourhoods [separate the two extra points](t2.md), but on each compact subspace the obstruction disappears, giving the [KC square property](kc-square.md).
