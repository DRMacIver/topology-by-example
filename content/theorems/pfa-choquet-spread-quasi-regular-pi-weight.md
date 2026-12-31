---
name: Countable $\pi$-weight in quasi-regular strongly Choquet spaces of countable spread under PFA
kind: implication
hypotheses: [quasi-regular, strongly-choquet, countable-spread]
conclusion: countable-pi-weight
axioms: [pfa]
status: lean
lean: TopologyByExample.ChoquetSpread.quasiRegular
lean_proof: "TopologyByExample.ChoquetSpread.quasiRegular (TopologyByExample.SetTheory.PFAFor.base a1) h1"
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every
[quasi-regular](../properties/quasi-regular.md)
[strongly Choquet](../properties/strongly-choquet.md) space of
[countable spread](../properties/countable-spread.md) has
[countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Take a [countable family](pfa-choquet-spread-open-closures.md) of nonempty
open sets refining the closures of all nonempty open sets. Quasi-regularity
puts such a closure inside each nonempty open set. Thus each nonempty open
set contains a family member. $\blacksquare$
