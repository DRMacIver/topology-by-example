---
name: Ordinal space $[0, \omega \cdot 2]$
aliases: ['$\omega + \omega + 1$']
family: countable-ordinal-spaces
hypothesis: [countable, above-omega, successor]
hypothesis_phrase: '$\alpha$ is a countable successor ordinal above $\omega$'
order: 3
witness: {α: TopologyByExample.OrdinalSpace.secondLimitSuccessor}
witness_proofs:
  countable: TopologyByExample.OrdinalSpace.secondLimit_countable
  above-omega: TopologyByExample.OrdinalSpace.omega_lt_secondLimitSuccessor
  successor: TopologyByExample.OrdinalSpace.secondLimitSuccessor_not_limit
example: 'the ordinal $\omega \cdot 2 + 1$'
example_name: 'the ordinal space $[0, \omega \cdot 2]$'
cross_ids:
  pi-base: S000034
construction: base
lean:
  module: TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
forms:
  subject: 'the ordinal space $[0, \omega \cdot 2]$'
---
## Definition

The **ordinal space $[0, \omega \cdot 2]$** consists of the ordinals at most
$\omega + \omega$, with the order topology. It includes both limit points,
$\omega$ and $\omega + \omega$.
