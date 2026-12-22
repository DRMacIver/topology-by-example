---
name: Ladder tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: inferInstance}
  - {condition: nontrivial, status: lean, lean: inferInstance}
lean:
  type: TopologyByExample.LadderTree.Space
  module: TopologyByExample.Spaces.LadderTree
forms:
  subject: the ladder tree
---
## Definition

For each countable limit ordinal $\delta>0$ choose a strictly increasing sequence $b_\delta\colon\mathbb N\to\delta$
with supremum $\delta$. The underlying set $X$ consists of all finite sequences of countable ordinals, called *nodes*,
and all the sequences $b_\delta$, called *branches*.

For a node $t$ let $[t]$ be the set of all points of $X$ having $t$ as an initial segment, including $t$ itself. For a
countable ordinal $\alpha$ write $t\alpha$ for the extension of $t$ by the term $\alpha$. A set $U\subseteq X$ is open if
the following conditions hold.

- If a node $t$ belongs to $U$, then $[t\alpha]\subseteq U$ for all but finitely many $\alpha$.
- If a branch $b_\delta$ belongs to $U$, then $[t]\subseteq U$ for some finite initial segment $t$ of $b_\delta$.

These sets are closed under finite intersections and arbitrary unions.

Each set $[t]$ is open. It is also closed. Indeed, let $s\notin[t]$ be a node. If a set $[s\alpha]$ meets $[t]$, then
$s\alpha$ is an initial segment of $t$, and this happens for at most one $\alpha$. A branch outside $[t]$ has an initial
segment of the same length as $t$ and different from $t$, and the set of points extending that segment misses $[t]$.

An infinite sequence of countable ordinals that is not a branch is called *missing*. A sequence that is not strictly
increasing is missing. For a sequence $c$ write $c|n$ for its first $n$ terms. If $c$ is missing, then the sets
$X\setminus[c|n]$ form an increasing open cover of $X$, since no point extends all the $c|n$. Hence every compact set is
disjoint from $[c|n]$ for some $n$.

## Description

The space is [Hausdorff](t2.md), [zero-dimensional](zero-dimensional.md) and
[Fréchet–Urysohn](frechet-urysohn.md). From any sequence of ω-covers one can
[choose one member of each to form an ω-cover](omega-rothberger.md), and every ω-cover has a
[groupable ω-subcover](omega-choose-groupable.md). The space is therefore
[Menger](../../theorems/omega-menger-implies-menger.md), but the second player has
[no winning strategy](strategically-menger.md) in the Menger game.

It is [not $k$-Lindelöf](k-lindelof.md). No nonempty open set
[lies in a compact set](nowhere-locally-compact.md), and the space is [not Baire](baire.md).
