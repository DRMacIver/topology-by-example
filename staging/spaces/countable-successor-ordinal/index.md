---
name: Ordinal space of a countable successor ordinal above $\omega$
aliases: ['closed ordinal space $[0, \Gamma]$', 'countable successor ordinal space', '$[0, \omega \cdot 2]$']
family: countable-ordinal-spaces
hypothesis: [countable, above-omega, successor]
hypothesis_phrase: '$\alpha$ is a countable ordinal greater than $\omega$ and not a limit ordinal'
order: 2
witness: {α: "Ordinal.omega0 * 2 + 1"}
witness_proofs:
  countable: TopologyByExample.OrdinalSpace.countable_Iio_omega0_mul_two_add_one
  above-omega: TopologyByExample.OrdinalSpace.omega0_lt_omega0_mul_two_add_one
  successor: TopologyByExample.OrdinalSpace.not_isSuccLimit_omega0_mul_two_add_one
example: '$\omega \cdot 2 + 1$, the space $[0, \omega \cdot 2]$'
cross_ids:
  steen-seebach: [41]
  pi-base: S000034
construction: base
lean:
  module: TopologyByExample.Wip.CountableOrdinalSpaces
forms:
  subject: 'the ordinal space of a countable successor ordinal above $\omega$'
---
## Definition

The ordinal space $[0, \alpha)$ for a countable ordinal $\alpha > \omega$ that is not a
limit ordinal, so that $\alpha = \beta + 1$ and the space is the closed ordinal space
$[0, \beta]$ of ordinals at most $\beta$, with the order topology. The example is
$\alpha = \omega \cdot 2 + 1$, the space
$[0, \omega \cdot 2] = \{0, 1, 2, \dots, \omega, \omega + 1, \omega + 2, \dots, \omega \cdot 2\}$.

## Description

It is countable and compact, and it is not discrete, since the point $\omega$ is not
isolated. The case $\alpha = \omega + 1$, left out here, gives the countable Fort space.
