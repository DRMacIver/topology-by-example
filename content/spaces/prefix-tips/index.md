---
name: Coloured fan with binary tips
construction: base
requires: [diamond]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PrefixTips.Space required_pos_diamond
  module: TopologyByExample.Spaces.PrefixTips
forms:
  subject: the coloured fan with binary tips
---
## Definition

Assume [diamond](../../axioms/diamond.md). Take the supports
$A_i\subseteq I=\omega_1$ and colours $t_i\in\mathbb N$ of the
[coloured ladder fan](../coloured-ladder-fan/index.md). Assign a
distinct infinite binary sequence $e_a$ to each $a\in I$. Write
$e_a\upharpoonright n$ for its prefix of length $n$.

To $I$ adjoin one tip $y_s$ for each finite binary string $s$,
including the empty string, and one further point $p$. Call a set
$T$ of finite binary strings *admissible* if only finitely many
$a\in I$ have infinitely many prefixes of $e_a$ in $T$.

A set $U$ is open if and only if it satisfies both conditions below.

* If $p\in U$, then $\{s:y_s\notin U\}$ is admissible.
* If $y_s\in U$ and $t_i$ is the length of $s$, then $U$ contains
  all but finitely many members of
  $\{a\in A_i:e_a\upharpoonright t_i=s\}$.

In particular each $a\in I$ is isolated.

## Description

The neighbourhoods of $p$ allow a
[point-finite refinement](metacompact.md) of every open cover.
Collapsing the tips at each level to one point and sending $p$
to the tip of level zero gives a map onto the coloured ladder fan.
Both [images](results/compact-images.md) and
[inverse images](results/compact-preimages.md) of compact sets are
compact. This lets us carry over the
[$k$-Menger property](k-menger.md),
[$\sigma$-relative compactness](sigma-relatively-compact.md)
and the [failure of $\sigma$-compactness](sigma-compact.md).
