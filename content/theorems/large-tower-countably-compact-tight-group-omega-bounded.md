---
name: 'Countably compact groups of countable tightness are ω-bounded when $\mathfrak t>\aleph_1$'
kind: implication
hypotheses: [admits-topological-group-structure, countably-compact, countable-tightness]
conclusion: omega-bounded
axioms: ['~tower-number-aleph-one']
status: lean
lean: TopologyByExample.Alpha.LargeTower.omega
lean_proof: >-
  @TopologyByExample.Alpha.LargeTower.omega X t h1 h2 h3 a1
---
## Statement

Suppose the [tower number](../axioms/tower-number-aleph-one.md)
exceeds $\aleph_1$. Every [countably compact](../properties/countably-compact.md)
[topological group](../properties/admits-topological-group-structure.md)
of [countable tightness](../properties/countable-tightness.md) is
[ω-bounded](../properties/omega-bounded.md).

## Proof

The [pseudo-intersection number](pseudo-intersection-and-tower-at-aleph-one.md)
also exceeds $\aleph_1$. Thus any countable subset lies in a
[closed compact subgroup](large-tower-countably-compact-group-hull.md).
Its closure is a closed subset of this compact subgroup and so
is compact. $\blacksquare$
