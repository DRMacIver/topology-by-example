---
name: A thick fence over a Ψ-space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LuzinFence.Space
  module: TopologyByExample.Spaces.LuzinFence
forms:
  subject: the thick fence over a Ψ-space
---
## Definition

Let $X$ be the [Ψ-space of a Luzin family with separated initial segments](../luzin-traces/index.md).
Form a space $V$ with points $e_n$, blocks $B_n=\{v_{n,r}:r\in\mathbb R\}$
for $n\in\mathbb N$, and one further point $t$. All these points
are distinct. The $e_n$ are isolated. Each point of $B_n$ has
smallest open neighbourhood
$$
P_n=B_n\cup\{e_n,e_{n+1}\}.
$$
At $t$ take the neighbourhood base
$$
T_m=\{t\}\cup\bigcup_{n\ge m}P_n.
$$
These sets and the isolated singletons form a base, since a block
that meets a basic set is contained in it together with its two
adjacent isolated points. Each $T_m$ contains $T_{m+1}$.

Adjoin a point $a$ to $X\times V$. A set is open if its trace on
the product is open and it contains $a$ whenever it meets
$X\times\{e_0\}$. Both requirements are preserved by arbitrary
unions and finite intersections. In particular $a$ is isolated.

## Description

The [closed copy of $X$](results/closed-rim.md) at level $t$ prevents
[collectionwise Hausdorffness](collectionwise-hausdorff.md).
The uncountable blocks force every countable closed set into that
copy, which allows [pseudonormality](pseudonormal.md) to persist.
Yet the point $a$ and the overlapping sets $P_n$ force every continuous
real function to be [constant](strongly-connected.md).

The space is [separable](separable.md),
[first countable](first-countable.md) and has a
[base of compact open sets](compact-open-basis.md).
