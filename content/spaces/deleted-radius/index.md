---
name: "Deleted radius topology"
aliases: []
cross_ids:
  steen-seebach: [77]
  pi-base: S000069
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DeletedRadius"
  module: TopologyByExample.Spaces.SparseTwin027
---
## Definition

For $p = (p_1, p_2) \in \mathbb{R}^2$ and $r > 0$ let $D_r(p)$ be the open Euclidean disc of radius
$r$ centred at $p$, and let
$$B_r(p) = D_r(p) \setminus \{(x, p_2) : x > p_1\},$$
the disc with the horizontal radius to the right of the centre removed. The **deleted radius
topology** is the topology on $\mathbb{R}^2$ in which a set $U$ is open if for each $p \in U$ there is
an $r > 0$ with $B_r(p) \subseteq U$.

These sets form a topology, since $B_r(p)$ increases with $r$. Each $B_r(p)$ is open. A point
$q \in B_r(p)$ off the horizontal line through $p$ has a small disc about it inside $D_r(p)$ missing
that line. A point $q \ne p$ on that line lies to the left of $p$; a small disc about it lies in
$D_r(p)$, and the points of $B_s(q)$ on the line lie at or to the left of $q$, so not on the deleted
radius of $p$. So the sets $B_r(p)$, $r > 0$, form a neighbourhood base at $p$.

## Description

The topology is [finer than the Euclidean one](results/finer-than-euclidean.md), so the space is
[submetrizable](submetrizable.md). It is [separable](separable.md),
[first countable](first-countable.md) and a [Baire space](baire.md); lines that are not horizontal
[are continuous](results/non-horizontal-lines.md), which makes the space
[path connected](path-connected.md) and [locally injectively path connected](locally-injectively-path-connected.md) (hence
[locally path connected](../../theorems/locally-injectively-path-connected-implies-locally-path-connected.md)).

A basic neighbourhood of a point meets the horizontal line through it only in the point and points
to its left. The space is [hereditarily Lindelöf](hereditarily-lindelof.md) but
[not second countable](second-countable.md), and
[every compact set has empty interior](results/compact-empty-interior.md), so the space is
[not σ-compact](sigma-compact.md). The closure of a basic neighbourhood contains the whole
disc, so it is [not semiregular](semiregular.md), and the first coordinate shows that it is
[not pseudocompact](pseudocompact.md).
