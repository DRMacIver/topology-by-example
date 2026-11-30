---
name: Ordinal space of a countable successor ordinal above $\omega$
aliases: ['closed ordinal space $[0, \Gamma]$', 'countable successor ordinal space', '$[0, \omega]$', '$\omega + 1$', countable Fort space, 'convergent sequence with its limit', 'one-point compactification of $\mathbb{N}$']
family: countable-ordinal-spaces
hypothesis: [countable, above-omega, successor]
hypothesis_phrase: '$\alpha$ is a countable ordinal greater than $\omega$ and not a limit ordinal'
order: 2
witness: {α: "(Ordinal.omega0 + 1 : Ordinal.{0})"}
witness_proofs:
  countable: TopologyByExample.OrdinalSpace.countable_Iio_omega0_add_one
  above-omega: TopologyByExample.OrdinalSpace.omega0_lt_omega0_add_one
  successor: TopologyByExample.OrdinalSpace.not_isSuccLimit_omega0_add_one
example: '$\omega + 1$, the space $[0, \omega]$ of a convergent sequence with its limit'
example_name: 'the ordinal space $[0, \omega]$'
cross_ids:
  steen-seebach: [23, 41]
  pi-base: [S000020, S000034]
construction: base
lean:
  module: TopologyByExample.Theorems.CountableOrdinalSpaces
forms:
  subject: 'the ordinal space of a countable successor ordinal above $\omega$'
---
## Definition

The ordinal space $[0, \alpha)$ for a countable ordinal $\alpha > \omega$ that is not a limit
ordinal. Then $\alpha = \beta + 1$, and the space is the closed ordinal space $[0, \beta]$ of
ordinals at most $\beta$, with the order topology. The example is $\alpha = \omega + 1$, the space
$[0, \omega] = \{0, 1, 2, \dots, \omega\}$: a sequence converging to $\omega$, together with its
limit. Another is $[0, \omega \cdot 2] = \{0, 1, 2, \dots, \omega, \omega + 1, \omega + 2, \dots, \omega \cdot 2\}$.

## Description

The space is countable and [compact](../../families/countable-ordinal-spaces/values/compact.md), and
it is [not discrete](../../families/countable-ordinal-spaces/values/not-discrete.md), since the point
$\omega$ is not isolated. The space $[0, \omega]$ is
[the Fort space on a countably infinite set](../../families/fort-spaces/results/omega-plus-one.md),
the one-point compactification of the discrete space $\mathbb{N}$.
