---
name: 'Finite powers of the Leptin group on $\omega_1$'
family: leptin-powers
hypothesis: [first, finite]
hypothesis_phrase: '$I$ has size $\aleph_1$ and $J$ is finite'
witness:
  I: TopologyByExample.OmegaOne
  J: Unit
witness_proofs:
  first: TopologyByExample.Leptin.omega_size
example: '$I=\omega_1$ and $J$ a singleton'
example_name: 'the one-row power on the countable ordinals'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.LeptinExamples
forms:
  subject: 'a finite power of a Leptin group with $\aleph_1$ columns'
---
## Definition

Take a [Leptin power](../../families/leptin-powers/index.md)
$H_I^J$ with $\aleph_1$ columns and a nonzero finite number of
rows. For example, take $I=\omega_1$ and $J$ a singleton.

## Description

These powers have [discrete biduals](../../families/leptin-powers/results/bidual.md)
and are [monotonically normal](../../families/leptin-powers/values/first-normal.md).
In the [Rothberger game](../../families/leptin-powers/values/finite-game.md)
the second player can win with full information.
