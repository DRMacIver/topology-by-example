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

For $p = (p_1, p_2) \in \mathbb{R}^2$ and $r > 0$ let $D_r(p)$ be the open Euclidean disc of radius
$r$ centred at $p$, and let
$$B_r(p) = D_r(p) \setminus \{(x, p_2) : x \ne p_1\},$$
the disc with its horizontal diameter removed, except for the centre. The **deleted diameter
topology** is the topology on $\mathbb{R}^2$ in which a set $U$ is open if for each $p \in U$ there
is an $r > 0$ with $B_r(p) \subseteq U$.

These sets form a topology, since $B_r(p)$ increases with $r$. Each $B_r(p)$ is open: a point
$q \ne p$ of $B_r(p)$ lies off the horizontal line through $p$, so a small disc about $q$ lies in
$D_r(p)$ and misses that line, and then $B_s(q) \subseteq B_r(p)$ for small $s$. So the sets
$B_r(p)$, $r > 0$, form a neighbourhood base at $p$.

## Description

The topology is [finer than the Euclidean one](results/finer-than-euclidean.md), so the space is
[submetrizable](submetrizable.md). It is [separable](separable.md),
[first countable](first-countable.md) and a [Baire space](baire.md). Every
parametrised line that is not horizontal [is continuous](results/non-horizontal-lines.md), and every point of a
basic neighbourhood other than its centre is joined to the centre by a non-horizontal segment inside it, so the space is
[path connected](path-connected.md) and [locally injectively path connected](locally-injectively-path-connected.md) (hence
[locally path connected](../../theorems/locally-injectively-path-connected-implies-locally-path-connected.md)).

Horizontal lines behave quite differently: [each is closed and discrete, of cardinality
$\mathfrak{c}$](results/horizontal-lines-closed-discrete.md), so the space
[has such a set](closed-discrete-continuum.md), and, being separable, is [not normal](../../theorems/jones-lemma-implies-not-normal.md) and
[not countably paracompact](../../theorems/jones-lemma-implies-not-countably-paracompact.md). The closure of a basic neighbourhood contains the whole disc, so the space is
[not semiregular](semiregular.md), and the first coordinate shows that it is
[not pseudocompact](pseudocompact.md).
