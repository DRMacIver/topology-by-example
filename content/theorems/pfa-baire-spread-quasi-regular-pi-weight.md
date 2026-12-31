---
name: Countable $\pi$-weight in quasi-regular Baire spaces of countable spread under PFA
kind: implication
hypotheses: [quasi-regular, baire, countable-spread]
conclusion: countable-pi-weight
axioms: [pfa]
status: lean
lean: TopologyByExample.BaireSpread.quasiRegular
lean_proof: "TopologyByExample.BaireSpread.quasiRegular a1 h1"
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every
[quasi-regular](../properties/quasi-regular.md)
[Baire space](../properties/baire.md) of
[countable spread](../properties/countable-spread.md) has
[countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Take a [countable family](pfa-baire-spread-open-closures.md) of nonempty
open sets refining the closures of all nonempty open sets.
Every nonempty open set contains $\overline V$ for some nonempty open $V$
by quasi-regularity. It therefore contains a member of the family.
$\blacksquare$
