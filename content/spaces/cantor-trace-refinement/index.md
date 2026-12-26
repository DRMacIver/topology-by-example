---
name: Cantor space refined along a countable dense set
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CantorTraceRefinement.Space
  module: TopologyByExample.Spaces.CantorTraceRefinement
forms:
  subject: Cantor space refined along a countable dense set
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ have its usual product topology and fix a countable dense subset $D$ of $C$.
On the same set define $X$ by taking as basic neighbourhoods at $x$ the sets
$$\{x\}\cup(U\cap D),$$
where $U$ is an ordinary open neighbourhood of $x$ in $C$.
These sets are closed under finite intersections at $x$.
At any point $y\in U\cap D$ the set $U\cap D$ is itself a basic neighbourhood
contained in the displayed set. This gives a topology.

## Description

Every ordinary open set stays open. The set $D$ is open in $X$ and retains its original
topology. It is [dense](separable.md), and its complement is an
[uncountable set with no accumulation point](countable-extent.md).
The space is [submetrizable](submetrizable.md) and [H-closed](h-closed.md).
It [fails to be Baire](baire.md), so it is not quasi-regular by the
[Baire theorem for feebly compact quasi-regular spaces](../../theorems/feebly-compact-quasi-regular-implies-baire.md)
and the [feeble compactness of quasi-H-closed spaces](../../theorems/quasi-h-closed-implies-feebly-compact.md).
