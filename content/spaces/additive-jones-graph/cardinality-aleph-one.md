---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.JonesGraph.Example.card
    lean_proof: 'fun h ↦ (TopologyByExample.JonesGraph.Example.card TopologyByExample.JonesGraph.unmatched).trans h'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.JonesGraph.Example.card
    lean_proof: 'fun h e ↦ h ((TopologyByExample.JonesGraph.Example.card TopologyByExample.JonesGraph.unmatched).symm.trans e)'
---
The [cardinality](../../families/jones-graphs/values/cardinality-c.md) is $\mathfrak c$.
Thus it equals $\aleph_1$ exactly when the
[continuum hypothesis](../../axioms/ch.md) holds. $\blacksquare$
