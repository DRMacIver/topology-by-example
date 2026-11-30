---
name: "Deleted diameter topology"
aliases: []
cross_ids:
  steen-seebach: [76]
  pi-base: S000068
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DeletedDiameter"
  module: TopologyByExample.Spaces.DeletedDiameter
---
## Definition

For $p \in \mathbb{R}^2$ and $r > 0$ let $D_r(p)$ be the open Euclidean disc of radius $r$ centred at
$p$, and let
$$B_r(p) = D_r(p) \setminus \{(x, p_2) : x \neq p_1\},$$
the disc with its horizontal diameter removed, except for the centre. The **deleted diameter
topology** is the topology on $\mathbb{R}^2$ in which a set $U$ is open if for each $p \in U$ there
is an $r > 0$ with $B_r(p) \subseteq U$.

These sets form a topology, since $B_r(p)$ increases with $r$. Each $B_r(p)$ is open: a point
$q \neq p$ of $B_r(p)$ lies off the horizontal line through $p$, so a small disc about $q$ lies in
$D_r(p)$ and misses that line, and then $B_s(q) \subseteq B_r(p)$ for small $s$. So the sets
$B_r(p)$, $r > 0$, form a neighbourhood base at $p$.

## Description

The topology is [finer than the Euclidean one](results/finer-than-euclidean.md), so the space is
[submetrizable](submetrizable.md). It is [separable](separable.md),
[first countable](first-countable.md) and a [Baire space](baire.md). Every line that is not
horizontal [carries a topology at least as coarse as its Euclidean one](results/non-horizontal-lines.md),
and the basic neighbourhoods are star-shaped about their centres along such lines, so the space is
[path connected](path-connected.md) and [locally path connected](locally-path-connected.md).

Horizontal lines behave quite differently: [each is closed and discrete, of cardinality
$\mathfrak{c}$](results/horizontal-lines-closed-discrete.md), so the space
[has such a set](closed-discrete-continuum.md), and, being separable, is neither normal nor
countably paracompact. The closure of a basic neighbourhood contains the whole disc, so the space is
[not semiregular](semiregular.md), and the first coordinate shows that it is
[not pseudocompact](pseudocompact.md).
