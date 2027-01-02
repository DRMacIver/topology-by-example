---
name: 'Under $\mathsf{MA}(\aleph_1)$, first-countable locally compact Scott dcpos are convergently strongly Choquet'
kind: implication
hypotheses: [first-countable, locally-compact, scott, d-space]
conclusion: convergently-strongly-choquet
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.QuasiMartin.convergentlyStronglyChoquet_of_dSpace
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md).
Every [first-countable](../properties/first-countable.md),
[locally compact](../properties/locally-compact.md)
[$d$-space](../properties/d-space.md) with the
[Scott topology](../properties/scott.md) is
[convergently strongly Choquet](../properties/convergently-strongly-choquet.md).

## Proof

Every first-countable locally compact Scott dcpo is
[sober](first-countable-locally-compact-scott-d-space-implies-sober.md).
Apply the [sober case](ma-aleph-one-first-countable-locally-compact-scott-sober-implies-convergently-strongly-choquet.md).
$\blacksquare$
