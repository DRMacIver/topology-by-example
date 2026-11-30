---
name: "Three-point space with open sets ∅, {0, 1} and the whole space"
aliases: [open extension of the two-point indiscrete space]
cross_ids:
  pi-base: S000204
construction:
  operator: open-extension
  args: [indiscrete-pair]
lean:
  type: "TopologyByExample.OpenExtension (WithTopology Bool ⊤)"
  module: TopologyByExample.Operators.OpenExtension
---
## Definition

The space is the set $\{0, 1, 2\}$ whose open sets are $\emptyset$, $\{0, 1\}$ and
$\{0, 1, 2\}$. It is the [open extension](../../operators/open-extension.md) of the
[two-point indiscrete space](../indiscrete-pair/index.md) $\{0, 1\}$ by the new point $2$.

## Description

As with the closed extension of the same space, the open sets form a chain, so the space is
hereditarily connected, hence completely normal, and every point other than $2$ lies in every
nonempty open set, so it is hyperconnected. Its closed sets are $\emptyset$, $\{2\}$ and the whole
space, so any two nonempty closed sets meet at $2$ and the space is ultraconnected.

It is not semiregular. A set is *regular open* if it is the interior of its closure. The closure
of the open set $\{0, 1\}$ is the whole space, so $\{0, 1\}$ is not regular open, and the only
regular open sets are $\emptyset$ and the whole space. These do not form a base, since
$\{0, 1\}$ is a neighbourhood of $0$ containing neither. The two-point indiscrete space itself is
semiregular, its only open sets being regular open; so an open extension of a semiregular space
need not be semiregular.
