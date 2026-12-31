---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.Independence.TaggedCorson.discrete_continuum
    lean_proof: TopologyByExample.Independence.TaggedCorson.discrete_continuum required_neg_martins_2d_axiom_2d_aleph_2d_one
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.Independence.TaggedCorson.not_discrete_continuum
    lean_proof: TopologyByExample.Independence.TaggedCorson.not_discrete_continuum required_neg_martins_2d_axiom_2d_aleph_2d_one
---
The [largest closed discrete subsets](results/sizes.md) have size
$\aleph_1$. Thus one has size $\mathfrak c$ exactly under the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
