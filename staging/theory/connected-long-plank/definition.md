---
name: Connected long-plank corkscrew
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ConnectedLongPlank.Space
  module: TopologyByExample.Wip.ConnectedLongPlank
forms:
  subject: the connected long-plank corkscrew
references:
  - source: willard
    locator: Exercise 18G(1)–(3)
    note: The ordinal-plank corkscrew underlying the construction.
---
## Definition

Let $L=\omega_1\times[0,1)$ in lexicographic order, with its order topology,
and let $\overline L=L\cup\{\infty\}$ be its one-point compactification.
Put
$$P=(\overline L\times[0,1])\setminus\{(\infty,1)\},\qquad
H=L\times\{1\},\qquad K=\{\infty\}\times[0,1).$$

Take copies $P_n$ for $n\in\mathbb Z$ and two additional points $a^-,a^+$.
A set is open if its intersection with every $P_n$ is open, if containing
$a^-$ requires it to contain all sufficiently negative copies, and if
containing $a^+$ requires it to contain all sufficiently positive copies.
Identify corresponding points of $H$ in copies $P_{2n}$ and $P_{2n+1}$,
and corresponding points of $K$ in copies $P_{2n-1}$ and $P_{2n}$.
The resulting quotient is the connected long-plank corkscrew.

## Description

The space is [regular](regular.md), [Hausdorff](t2.md),
[connected](connected.md) and [locally connected](locally-connected.md).
Every continuous map to a metric space
[takes the same value at its two ideal ends](ideal-values.md),
so the space is [not completely regular](not-completely-regular.md).
