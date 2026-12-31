---
name: Countable $\pi$-weight in semiregular Baire spaces of countable spread under PFA
kind: implication
hypotheses: [baire, countable-spread, semiregular]
conclusion: countable-pi-weight
axioms: [pfa]
status: lean
lean: TopologyByExample.BaireSpread.semiregular
lean_proof: "TopologyByExample.BaireSpread.semiregular a1"
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every
[semiregular](../properties/semiregular.md)
[Baire space](../properties/baire.md) of
[countable spread](../properties/countable-spread.md) has
[countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Let $\mathcal D$ be a [countable family](pfa-baire-spread-open-closures.md)
of nonempty open sets refining the closures of all nonempty open sets.
Each nonempty open set contains a nonempty
[regular open](../glossary/regular-open-set.md) set $V$.
Some $D\in\mathcal D$ lies inside $\overline V$, hence inside
$\operatorname{int}\overline V=V$ by openness. Thus $\mathcal D$
is a $\pi$-base. $\blacksquare$
