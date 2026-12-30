---
name: Ordinal rectangle with countably many corners
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SplitOrdinalCorner.Space
  module: TopologyByExample.Spaces.SplitOrdinalCorner
forms:
  subject: the ordinal rectangle with countably many corners
---
## Definition

Let $P=[0,\omega_1)\times[0,\omega_2)$ with the product of the order
topologies, where $\omega_1$ and $\omega_2$ are the first two uncountable
initial ordinals. Adjoin distinct points $c_n$ for $n\in\mathbb N$,
called *corners*. Keep $P$ open with its original topology. A
neighbourhood base at $c_n$ consists of the sets
$$
\{c_n\}\cup\big((a,\omega_1)\times(b,\omega_2)\big),
\qquad a<\omega_1,\quad b<\omega_2.
$$

## Description

Every countable family of neighbourhoods of corners has a common
point in $P$. This makes the space
[strongly star-compact](strongly-star-compact.md), although the corners
form an infinite closed discrete set and
[countable compactness fails](countably-compact.md).

A pair of distinct corners cannot be separated by disjoint open sets.
Nevertheless the space is [locally Hausdorff](locally-hausdorff.md).
The unequal cofinalities of the two sides of the rectangle keep compact
sets from accumulating at the corners, and the
[square is KC](kc-square.md).
