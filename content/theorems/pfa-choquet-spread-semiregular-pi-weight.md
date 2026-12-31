---
name: Countable $\pi$-weight in semiregular strongly Choquet spaces of countable spread under PFA
kind: implication
hypotheses: [strongly-choquet, countable-spread, semiregular]
conclusion: countable-pi-weight
axioms: [pfa]
status: lean
lean: TopologyByExample.ChoquetSpread.semiregular
lean_proof: "TopologyByExample.ChoquetSpread.semiregular (TopologyByExample.SetTheory.PFAFor.base a1)"
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every
[semiregular](../properties/semiregular.md)
[strongly Choquet](../properties/strongly-choquet.md) space of
[countable spread](../properties/countable-spread.md) has
[countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Take a [countable family](pfa-choquet-spread-open-closures.md) of nonempty
open sets refining the closures of all nonempty open sets. Each nonempty
open set contains a nonempty
[regular open](../glossary/regular-open-set.md) set $V$. Some family member
is contained in $\overline V$, hence in $\operatorname{int}\overline V=V$
by openness. The family is a $\pi$-base. $\blacksquare$
