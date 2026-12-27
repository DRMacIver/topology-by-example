---
name: 'Countable character from small closures under Martin’s axiom at $\aleph_1$'
kind: general
status: lean
axioms: [martins-axiom-aleph-one]
lean: TopologyByExample.CompactHausdorff.dense_countable_character_of_ma_closure_weight
concerns:
  properties: [compact, t2, countable-tightness, first-countable]
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md).
Let $X$ be a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space of
[countable tightness](../properties/countable-tightness.md) in which
each countable set has closure of weight at most $\aleph_1$. The points
of countable character are dense in $X$.

## Proof

Under this axiom the [covering number of the meagre ideal exceeds
$\aleph_1$](martins-axiom-aleph-one-implies-not-meagre-covering-aleph-one.md).
Apply the [criterion for countable closures](countable-character-small-closures.md). $\blacksquare$
