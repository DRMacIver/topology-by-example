---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.Independence.TaggedCorson.cardinality_aleph_one
    lean_proof: TopologyByExample.Independence.TaggedCorson.cardinality_aleph_one required_neg_martins_2d_axiom_2d_aleph_2d_one
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.Independence.TaggedCorson.not_cardinality_aleph_one
    lean_proof: TopologyByExample.Independence.TaggedCorson.not_cardinality_aleph_one required_neg_martins_2d_axiom_2d_aleph_2d_one
---
The [size of the space](results/sizes.md) is $\mathfrak c$, so it
equals $\aleph_1$ exactly under the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
