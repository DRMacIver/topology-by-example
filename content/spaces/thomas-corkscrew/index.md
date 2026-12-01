---
name: Thomas corkscrew
aliases: ["Thomas's corkscrew"]
cross_ids:
  steen-seebach: [94]
  pi-base: S000092
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ThomasCorkscrew.Space
  module: TopologyByExample.Spaces.ThomasCorkscrew
forms:
  subject: the Thomas corkscrew
references:
  - {source: steen-seebach-2e, locator: 'Example 94, pp. 113–114'}
  - {source: pi-base, locator: S000092}
---
## Definition

Let $P$ be the [Thomas plank](../thomas-plank/index.md), with top edge
$H=\mathbb R\times\{\omega\}$ and right edge
$K=\{\infty\}\times\mathbb N$. Take copies $P_n$ for $n\in\mathbb Z$ and
adjoin two points $a^-$ and $a^+$. A set is open precisely when its
trace on each plank is open and it satisfies both end conditions. A set
containing $a^-$ must contain every $P_n$ for all sufficiently small $n$.
A set containing $a^+$ must contain every $P_n$ for all sufficiently
large $n$.

Identify corresponding top-edge points of $P_{2n}$ and $P_{2n+1}$, and
corresponding right-edge points of $P_{2n-1}$ and $P_{2n}$. Give the
resulting space the quotient topology. These are the identifications
and end neighbourhoods used in the [Tychonoff corkscrew](../tychonoff-corkscrew/index.md).

## Description

The space is [regular](regular.md), and its two ends have the
[same value under every continuous real function](results/ideal-values.md).
It is [metacompact](metacompact.md). Each [closed quadrant](results/closed-plank.md)
obstructs [countable paracompactness](countably-paracompact.md).
