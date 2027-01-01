---
name: Quasi-Polish spaces as open images of Baire space
kind: general
concerns:
  properties: [quasi-polish, t0, convergently-strongly-choquet]
  spaces: [baire-space]
status: lean
lean: TopologyByExample.QuasiPolishSpace.openQuotient_iff
references:
  - {source: de-brecht-quasi-polish, locator: "Theorem 41", note: "the theorem"}
---
## Statement

A nonempty [$T_0$](../properties/t0.md) space $X$ is
[quasi-Polish](../properties/quasi-polish.md) if and only if there is a
continuous open surjection from [Baire space](../spaces/baire-space/index.md)
$\mathbb N^{\mathbb N}$ onto $X$.

## Proof

*An open image is quasi-Polish.* Baire space is
[separable](countable-power-separable.md) and
[completely metrizable](countable-power-completely-metrizable.md), since
the countable discrete space $\mathbb N$ is separable and
[completely metrizable](discrete-implies-completely-metrizable.md).
It is therefore [quasi-Polish](polish-implies-quasi-polish.md).
The conclusion follows since [continuous open surjections onto $T_0$ spaces
preserve quasi-Polishness](quasi-polish-open-images.md).

*Constructing the open surjection.* Suppose $X$ is quasi-Polish. Fix a
countable base $\mathcal B$ and a
[convergent strategy](completely-quasi-metrizable-implies-convergently-strongly-choquet.md)
for the second player in the [strong Choquet game](../properties/convergently-strongly-choquet.md).
We assign a nonempty
open set $W_s$ and a finite play to each finite sequence $s$ of natural
numbers. Start with $W_\varnothing=X$ and the empty play.

Given $s$, let $V_x$ be the strategy's reply to the move $(x,W_s)$ after
the play at $s$, for each $x\in W_s$. List the nonempty members of
$\mathcal B$ contained in some $V_x$ as $W_{s^\frown i}$ for
$i\in\mathbb N$, allowing repetitions. These sets form a base for $W_s$.
Indeed, for $y\in W_s$ and a neighbourhood $U$ of $y$, some basic
neighbourhood of $y$ lies in $U\cap V_y$. For each child choose a
witnessing $x$ and append $(x,W_s)$ and $V_x$ to the play. The next
move may use $W_{s^\frown i}$ since it lies in this reply.

For $a\in\mathbb N^{\mathbb N}$, the sets $W_{a\upharpoonright n}$
along the resulting play form a neighbourhood base at a point $g(a)$.
The $T_0$ assumption makes this point unique. If $U$ is a neighbourhood
of $g(a)$, choose $n$ with $W_{a\upharpoonright n}\subseteq U$.
Every sequence agreeing with $a$ on the first $n$ entries maps into
that set, so $g$ is continuous.

In fact $g$ maps the basic open set of sequences extending $s$ onto $W_s$.
Each such sequence maps into $W_s$. Conversely, for $y\in W_s$, list a
countable neighbourhood base at $y$ with repetitions. Extend $s$ one
entry at a time, choosing a child containing $y$ inside the next member
of this base. The resulting sets form a neighbourhood base at $y$, so
the branch maps to $y$. Thus $g$ is open, and taking $s=\varnothing$
shows that it is onto. $\blacksquare$
