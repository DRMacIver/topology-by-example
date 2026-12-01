---
name: Hart's modified cocountable topology
aliases: [KP Hart's non-sequentially discrete modified cocountable topology]
cross_ids:
  pi-base: S000183
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.HartModifiedCocountable
  module: TopologyByExample.Spaces.HartModifiedProperties
references:
  - {source: pi-base, locator: S000183}
  - {source: hart-2023-modified-cocountable, locator: "Answer of 18 August 2023", note: "The continuum-sized representative follows S000183."}
forms:
  subject: Hart's modified cocountable topology
---
## Definition

Let $Y$ be the real line with the cocountable topology, and let
$Z=\mathbb N\cup\{\infty\}$ be a convergent sequence with its limit.
On the disjoint union $X=Y\sqcup Z$, declare $U$ open if it is empty, or if
$X\setminus U$ is countable and $U\cap Z$ is open in $Z$.
Thus the nonempty open sets have the form $(Y\setminus C)\cup V$, where
$C\subseteq Y$ is countable and $V$ is open in $Z$.

The inclusions identify $Y$ with an [open subspace](results/open-cocountable-part.md)
and $Z$ with a [closed subspace](results/closed-sequence.md).

## Description

This is a [hyperconnected](hyperconnected.md), [$T_1$](t1.md),
[Lindelöf](lindelof.md) space of [cardinality continuum](cardinality-c.md).
It is [not separable](separable.md) and [not first countable](first-countable.md).
Every [compact subset is countable](results/compact-subsets.md), and
[every path is constant](totally-path-disconnected.md).
The space is [of second category](second-category.md) but
[not countably metacompact](countably-metacompact.md),
[not weakly locally compact](weakly-locally-compact.md), and
[not σ-compact](sigma-compact.md).
