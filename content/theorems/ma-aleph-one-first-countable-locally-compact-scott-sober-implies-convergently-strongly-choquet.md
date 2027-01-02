---
name: 'Under $\mathsf{MA}(\aleph_1)$, first-countable locally compact sober Scott spaces are convergently strongly Choquet'
kind: implication
hypotheses: [first-countable, locally-compact, scott, sober]
conclusion: convergently-strongly-choquet
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.QuasiMartin.convergentlyStronglyChoquet
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md).
Every [first-countable](../properties/first-countable.md),
[locally compact](../properties/locally-compact.md)
[sober](../properties/sober.md) space with the
[Scott topology](../properties/scott.md) is
[convergently strongly Choquet](../properties/convergently-strongly-choquet.md).

## Proof

For any compact $K$ inside an open $U$, the
[Scott space covering theorem](ma-aleph-one-scott-countable-predecessors.md)
covers any $\aleph_1$ points of $K$ by countably many upper cones
generated in $U$. First countability, local compactness and sobriety
then give a [convergent strategy](convergent-choquet-predecessor-covers.md).
$\blacksquare$
