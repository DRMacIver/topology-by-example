---
name: Ordinal space $[0, \omega^2]$
aliases: ['$\omega^2 + 1$']
family: countable-ordinal-spaces
hypothesis: [countable, above-omega, successor]
hypothesis_phrase: '$\alpha$ is a countable successor ordinal above $\omega$'
order: 4
witness: {α: TopologyByExample.SmallPropertySetWitnesses.omegaSquaredSuccessor}
witness_proofs:
  countable: TopologyByExample.SmallPropertySetWitnesses.omegaSquared_countable
  above-omega: TopologyByExample.SmallPropertySetWitnesses.omega_lt_omegaSquared
  successor: TopologyByExample.SmallPropertySetWitnesses.omegaSquared_not_limit
example: 'the ordinal $\omega^2 + 1$'
example_name: 'the ordinal space $[0, \omega^2]$'
construction: base
lean:
  module: TopologyByExample.Spaces.SmallPropertySetWitnesses
forms:
  subject: 'the ordinal space $[0, \omega^2]$'
---
## Definition

The **ordinal space $[0, \omega^2]$** consists of all ordinals at most $\omega^2$, equipped with the order topology.

## Description

Its isolated points are $0$ and the successor ordinals, its first Cantor–Bendixson derived set consists of the limit ordinals $\omega \cdot (n + 1)$ ($n \in \mathbb{N}$) together with $\omega^2$, and its second derived set is the singleton $\{\omega^2\}$. Consequently it is [not almost discrete](almost-discrete.md), has [finite Cantor–Bendixson rank](finite-cantor-bendixson-rank.md), and satisfies the [homeomorphism fixed-point property](homeomorphism-fixed-point-property.md) because every autohomeomorphism must fix $\omega^2$.
