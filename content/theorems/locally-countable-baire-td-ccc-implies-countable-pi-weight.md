---
name: Locally countable Baire $T_D$ spaces with the countable chain condition have countable $\pi$-weight
kind: implication
hypotheses: [t-d, locally-countable, baire, countable-chain-condition]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.CountablePiWeight.of_td_baire_locallyCountable_ccc
---
## Statement

Every [locally countable](../properties/locally-countable.md)
[Baire](../properties/baire.md) [$T_D$](../properties/t-d.md) space
satisfying the [countable chain condition](../properties/countable-chain-condition.md)
has [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

The [isolated points are dense](locally-countable-baire-td-implies-countable-pi-character.md),
so the open singletons form a $\pi$-base. They are pairwise disjoint,
hence countable in number by the countable chain condition. $\blacksquare$
