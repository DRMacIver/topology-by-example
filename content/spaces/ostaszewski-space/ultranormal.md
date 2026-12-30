---
value: true
status: lean
lean: TopologyByExample.HalfLineBridges.Example.ultranormal
lean_proof: TopologyByExample.HalfLineBridges.Example.ultranormal required_pos_diamond
---
## Proof

Let $A$ and $B$ be disjoint closed sets. By the
[closed-set dichotomy](results/closed.md), each is compact or has
countable complement. They cannot both have countable complements
since the space is uncountable. We may therefore assume $A$ is
compact.

Cover $A$ by clopen sets missing $B$, using
[zero-dimensionality](zero-dimensional.md). Finitely many suffice.
Their union is a clopen set containing $A$ and disjoint from $B$.
$\blacksquare$
