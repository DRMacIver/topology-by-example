---
name: 'Under $\mathsf{MA}(\aleph_1)$, hereditarily collectionwise normal $R_1$ spaces of pointwise countable type have $\alpha_1$'
kind: implication
hypotheses: [r1, hereditarily-collectionwise-normal, pointwise-countable-type]
conclusion: alpha-1
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.AlphaSpread.type_selection
lean_proof: "(@TopologyByExample.AlphaSpread.type_selection X t h1 h2 a1 h3).1"
---
## Statement

Assume [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md).
Every [hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md)
[$R_1$](../properties/r1.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

Let $C$ be a closed separable subspace. Its inclusion is proper,
so $C$ [inherits pointwise countable type](pointwise-countable-type-proper-preimages.md).
It satisfies the [countable chain condition](separable-implies-countable-chain-condition.md),
so hereditary collectionwise normality gives
[countable spread](ccc-hereditarily-collectionwise-normal-implies-countable-spread.md).
It is therefore [first countable](ma-aleph-one-r1-countable-spread-pointwise-countable-type-first-countable.md).
Apply the [closed separable selection criterion](alpha-countable-closure-selection.md).
$\blacksquare$
