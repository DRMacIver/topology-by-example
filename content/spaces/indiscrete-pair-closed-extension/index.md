---
name: "Three-point space with open sets ∅, {0} and the whole space"
aliases: [closed extension of the two-point indiscrete space]
cross_ids:
  pi-base: S000203
construction:
  operator: closed-extension
  args: [indiscrete-pair]
lean:
  type: "TopologyByExample.ClosedExtension (WithTopology Bool ⊤)"
  module: TopologyByExample.Operators.ConsolidatedPart01
---
## Definition

The space is the set $\{0, 1, 2\}$ whose open sets are $\emptyset$, $\{0\}$ and
$\{0, 1, 2\}$. It is the [closed extension](../../operators/closed-extension.md) of the
[two-point indiscrete space](../indiscrete-pair/index.md) $\{1, 2\}$ by the new point $0$.

## Description

The point $0$ lies in every nonempty open set, so the space is
[hyperconnected](../../theorems/closed-extension-hyperconnected.md). Its open sets $\emptyset$,
$\{0\}$ and $\{0, 1, 2\}$ form a chain, so the space is
[hereditarily connected](../../theorems/closed-extension-hereditarily-connected.md), every subset
being connected, and hence
[completely normal](../../theorems/hereditarily-connected-implies-completely-normal.md). Its closed
sets $\emptyset$, $\{1, 2\}$ and $\{0, 1, 2\}$ form a chain too, so any two nonempty closed sets
meet and the space is [ultraconnected](../../theorems/closed-extension-ultraconnected.md).

It is [not regular](../../theorems/closed-extension-not-regular.md): the point $0$ and the closed
set $\{1, 2\}$ have no disjoint neighbourhoods, since the only open set containing $\{1, 2\}$ is
the whole space. It is [not T₀](../../theorems/closed-extension-t0.md), since $1$ and $2$ have
the same neighbourhoods. So a completely
normal space need not be regular.
