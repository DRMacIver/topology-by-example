---
name: Ordinal space $[0, \omega^\omega]$
aliases: ['$\omega^\omega + 1$']
family: countable-ordinal-spaces
hypothesis: [countable, above-omega, successor]
hypothesis_phrase: '$\alpha$ is a countable successor ordinal above $\omega$'
order: 5
witness: {α: TopologyByExample.SmallPropertySetWitnesses.omegaToOmegaSuccessor}
witness_proofs:
  countable: TopologyByExample.SmallPropertySetWitnesses.omegaToOmega_countable
  above-omega: TopologyByExample.SmallPropertySetWitnesses.omega_lt_omegaToOmega
  successor: TopologyByExample.SmallPropertySetWitnesses.omegaToOmega_not_limit
example: 'the ordinal $\omega^\omega + 1$'
example_name: 'the ordinal space $[0, \omega^\omega]$'
construction: base
lean:
  module: TopologyByExample.Spaces.SmallPropertySetWitnesses
forms:
  subject: 'the ordinal space $[0, \omega^\omega]$'
---
## Definition

The **ordinal space $[0, \omega^\omega]$** consists of all ordinals at most $\omega^\omega$, equipped with the order topology.

## Description

For every $n \in \mathbb{N}$, the ordinal $\omega^n$ belongs to the $n$-th Cantor–Bendixson derived set, while every ordinal strictly below $\omega^\omega$ lies below some $\omega^n$ and exits the $n$-th derived set. Thus the space is [not almost discrete](almost-discrete.md), does not have [finite Cantor–Bendixson rank](finite-cantor-bendixson-rank.md), and satisfies the [homeomorphism fixed-point property](homeomorphism-fixed-point-property.md) because $\omega^\omega$ is the unique point in the intersection of all finite derived sets.
