---
name: "Even-tails semiregular poset"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.EvenTails.instNonempty
lean:
  type: TopologyByExample.EvenTails.X
  module: TopologyByExample.Spaces.EvenTails
forms:
  subject: the even-tails semiregular poset
---
## Definition

Order the countable family of subsets of $\mathbb{N} \cup \{\infty\}$ consisting of all singletons $\{n\}$ ($n \in \mathbb{N}$), $\{\infty\}$, every tail $[n, \infty) \cup \{\infty\}$, and the set of even numbers together with $\infty$ by reverse inclusion, and equip it with the upper-set topology.

## Description

The space is [countable](countable.md), [semiregular](semiregular.md), [ultraconnected](ultraconnected.md), [fully T₄](fully-t4.md), [locally compact](locally-compact.md), and [Alexandrov](alexandrov.md), yet [not coherent](coherent.md).
