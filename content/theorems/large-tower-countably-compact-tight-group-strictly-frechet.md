---
name: 'Strict Fréchet selection in countably compact groups of countable tightness when $\mathfrak t>\aleph_1$'
kind: implication
hypotheses: [admits-topological-group-structure, countably-compact, countable-tightness]
conclusion: strictly-frechet-urysohn
axioms: ['~tower-number-aleph-one']
status: lean
lean: TopologyByExample.Alpha.LargeTower.selection
lean_proof: >-
  (@TopologyByExample.Alpha.LargeTower.selection X t h1 h2 h3 a1).2
---
## Statement

Suppose the [tower number](../axioms/tower-number-aleph-one.md)
exceeds $\aleph_1$. Every [countably compact](../properties/countably-compact.md)
[topological group](../properties/admits-topological-group-structure.md)
of [countable tightness](../properties/countable-tightness.md) is
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

The [pseudo-intersection number](pseudo-intersection-and-tower-at-aleph-one.md)
also exceeds $\aleph_1$. Hence every closed separable subspace is
first countable, being contained in a
[second countable subgroup](large-tower-countably-compact-group-hull.md).
Together with countable tightness this gives
[strict Fréchet selection](alpha-countable-closure-selection.md).
$\blacksquare$
