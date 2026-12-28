---
name: 'The closed ordinal interval $[0,\omega_1]$ with countable deletions of limit ordinals'
construction: base
lean:
  type: TopologyByExample.RefinedOmegaOne.Space
  module: TopologyByExample.Spaces.RefinedOmegaOne
forms:
  subject: 'the closed ordinal interval $[0,\omega_1]$ with countable deletions of limit ordinals'
---
## Definition

In the [closed ordinal interval](../omega-one-plus-one/index.md)
$[0,\omega_1]$, let $F$ be the set of nonisolated points, namely the
nonzero limit ordinals including $\omega_1$. Give the interval the
topology with basic open sets $U\setminus E$, where $U$ is open
in the order topology and $E$ is a countable subset of $F$.

## Description

The ordinal $0$ and the successors are dense in the order topology.
They survive every allowed deletion, which keeps the space
[H-closed](h-closed.md). The neighbourhoods of $\omega_1$ still
have countable complements, giving the second player a
[winning strategy in the Rothberger game](strategically-rothberger.md).

The set $F$ is closed, as its complement consists of isolated
points. It is [uncountable](results/limit-ordinals.md) and each
of its countable subsets is closed. These facts obstruct both the
[Lindelöf Σ property](lindelof-sigma.md) and
[compact coherence](k1-space.md).
