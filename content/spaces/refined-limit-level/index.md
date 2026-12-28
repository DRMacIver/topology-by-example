---
name: Compact levels with a refined limit
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RefinedLimitLevel.Space
  module: TopologyByExample.Spaces.RefinedLimitLevel
forms:
  subject: the compact levels with a refined limit
---
## Definition

Write $Y^*$ for the [one-point compactification](../../operators/one-point-compactification.md)
of $Y$, with new point $\infty$. Take
$K=\mathbb C^*\times\mathbb R^*$ and $X=K\times\mathbb N^*$.
Here $\mathbb C$ is the plane and $\mathbb N$ is discrete, so
$\mathbb N^*$ is a convergent sequence with its limit. Write
$D=K\times\mathbb N$ for the union of the finite levels.

Fix an injection $q:\omega_1\to\mathbb R$ from the set of countable
ordinals. Distinguish two subsets of the limit level $K\times\{\infty\}$.

* Give $P=\{(z,\infty,\infty):z\in\mathbb C\}$ the
  [radial interval topology](../radial-interval/index.md). An open
  set meets each line through the origin in a relatively open set.
* Give $L=\{(\infty,q(\alpha),\infty):\alpha<\omega_1\}$ the
  [left-ray refinement](../coded-left-ray-omega-one/index.md).
  At $\alpha$ the basic neighbourhoods consist of the points indexed by
  $\beta\leq\alpha$ with $q(\beta)$ in a given open interval about
  $q(\alpha)$.

A set $W\subseteq X$ is open if its traces on $P$ and $L$ are open in
the indicated topologies and for every $x\in W$ there is a product
open neighbourhood $U$ of $x$ with $U\cap D\subseteq W$. These
conditions are preserved under arbitrary unions and finite intersections.
They impose no further restrictions on the trace on the limit level.

## Description

The finite levels witness [countable pracompactness](countably-pracompact.md).
The space is [submetrizable](submetrizable.md), so it
[has a regular $G_\delta$-diagonal](../../theorems/submetrizable-implies-regular-gdelta-diagonal.md).
Yet its limit level is a
[disconnected quasicomponent](connected-quasicomponents.md).
The [closed radial plane](results/plane.md) rules out
[$\alpha_4$](alpha-4.md), while the left-ray copy obstructs
[van Douwen's D-space property](van-douwen-d-space.md).
