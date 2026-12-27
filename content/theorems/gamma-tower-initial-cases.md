---
name: 'Two consistent hypotheses for completely normal initial parts'
kind: general
concerns:
  properties: [completely-normal]
status: lean
lean: TopologyByExample.Forcing.GammaTower.initial_cases
---
## Statement

Each of the following hypotheses is consistent relative to ZFC
and gives [$2^{\aleph_1}=\mathfrak c$](../axioms/continuum-power-aleph-one.md).
They give opposite answers to whether *some* tower of least length
has a completely normal [initial part](../spaces/franklin-rajagopalan-initial/index.md).

* Under [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md)
  and the [NSV ccc tower principle](../axioms/nsv-tower.md),
  complete normality of the initial part depends on the tower.
* If $2^{\aleph_1}=\mathfrak c$ and
  [every $Q$-set in Cantor space is countable](../axioms/uncountable-q-set.md),
  no tower of least length has a completely normal initial part.

## Proof

*Dependence.* The first hypothesis gives
[both choices](gamma-tower-nsv-choices.md). The completely
normal example [gives an uncountable $Q$-set](../families/gamma-towers/results/complete-q.md),
so [the powers agree](uncountable-q-powers.md).
The joint consistency is that of the
[NSV construction with Martin’s axiom at $\aleph_1$](../axioms/nsv-tower.md).

*Nonexistence.* The [initial part](gamma-tower-initial.md)
of every such tower would need an uncountable $Q$-set for
complete normality by the same argument. The
[iteration giving equal powers without uncountable $Q$-sets](equal-powers-without-q.md)
gives consistency of the second hypothesis. $\blacksquare$
