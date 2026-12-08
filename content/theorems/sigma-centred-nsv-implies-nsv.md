---
name: Every $\sigma$-centred NSV tower is an NSV ccc tower
kind: general
status: lean
lean: TopologyByExample.OrdinalCombinatorics.existsNSVTower_of_existsSigmaCentredNSVTower
axiom_implication:
  hypothesis: sigma-centred-nsv-tower
  conclusion: nsv-tower
references:
- source: nyikos-soukup-velickovic-1995
  locator: Lemma 2.1, p. 15
  note: every sigma-centred poset satisfies the countable chain condition
---
## Statement

The [$\sigma$-centred NSV tower principle](../axioms/sigma-centred-nsv-tower.md) implies the [NSV ccc tower principle](../axioms/nsv-tower.md).

## Proof

Every $\sigma$-centred partial order satisfies the countable chain condition, because any uncountable subset must place two distinct elements into the same centred piece, where they have a common upper bound. Hence if $P(A, C)$ is $\sigma$-centred for every club $C \subseteq \omega_1$, then $P(A, C)$ is ccc for every club $C \subseteq \omega_1$. $\blacksquare$
