---
name: Ordinal space of a countable limit ordinal above $\omega$
aliases: ['open ordinal space $[0, \Gamma)$', 'countable limit ordinal space', '$[0, \omega \cdot 2)$']
family: countable-ordinal-spaces
hypothesis: [countable, above-omega, limit]
hypothesis_phrase: '$\alpha$ is a countable limit ordinal greater than $\omega$'
order: 1
witness: {α: "(Ordinal.omega0 * 2 : Ordinal.{0})"}
witness_proofs:
  countable: TopologyByExample.OrdinalSpace.countable_Iio_omega0_mul_two
  above-omega: TopologyByExample.OrdinalSpace.omega0_lt_omega0_mul_two
  limit: TopologyByExample.OrdinalSpace.isSuccLimit_omega0_mul_two
example: '$\omega \cdot 2$, the space $[0, \omega \cdot 2)$'
cross_ids:
  steen-seebach: [40]
  pi-base: S000033
construction: base
lean:
  module: TopologyByExample.Theorems.CountableOrdinalSpaces
forms:
  subject: 'the ordinal space of a countable limit ordinal above $\omega$'
---
## Definition

The ordinal space $[0, \alpha)$ for a countable limit ordinal $\alpha > \omega$: the
ordinals below $\alpha$ with the order topology. The example is $\alpha = \omega \cdot 2$,
the space $[0, \omega \cdot 2) = \{0, 1, 2, \dots, \omega, \omega + 1, \omega + 2, \dots\}$.

## Description

It is countable and not compact, since $\alpha$ is a limit ordinal, and it is not
discrete, since the point $\omega$ is not isolated.
