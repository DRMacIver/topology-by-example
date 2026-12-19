---
name: A common endpoint over sequences of infinite support
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SimpleTails.Space
  module: TopologyByExample.Spaces.SimpleTails
forms:
  subject: the space with a common endpoint over sequences of infinite support
---
## Definition

Let $E=\mathbb{R}^{\mathbb{N}}$ with the product topology, and let
$B\subseteq E$ consist of the eventually zero sequences.
Write $Y=E\times\mathbb{R}$ and $L_x=\{x\}\times\mathbb{R}$ for the
line over $x\in E$. Call $h$ the *height* of $(x,h)\in Y$.

Adjoin one point $p$ to form $X$. A set $U\subseteq X$ is open if
$U\cap Y$ is open in $Y$ and, whenever $p\in U$, both of the
following conditions hold.

* There is a closed countable set $K\subseteq E$ such that
  $L_x\subseteq U$ for every $x\notin K$.
* There is a real number $c$ such that $(x,h)\in U$ whenever
  $x\notin B$ and $h>c$.

For a finite intersection one can take the union of the exceptional
sets and the maximum of the bounds. A union containing $p$ inherits
both conditions from any member containing $p$.

## Description

This [$k_2$-Hausdorff space](k2-hausdorff.md) is
[locally simply connected](locally-simply-connected.md), hence
[$LC^1$](../../theorems/locally-simply-connected-implies-lc-one.md).
Every open neighbourhood of $p$ is simply connected, yet
[none is arc connected](locally-arc-connected.md).
