---
name: Descending two-spheres
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DescendingSpheres.Point
  module: TopologyByExample.Spaces.DescendingSpheres
forms:
  subject: the space of descending two-spheres
---
## Definition

Let $X$ consist of a point $p$, an increasing chain $r_0<r_1<\dots$ and, for each
$n\in\mathbb N$, a copy $A_n$ of the
[four-point circle](../pseudocircle/index.md). Each $A_n$ has two
incomparable lower points and two incomparable upper points, with
both lower points below both upper points. Mark one lower point $t_n$.

Put $p$ below every point of every $A_n$. Put $r_i$ below all of $A_j$
when $i\le j$, and $t_i$ below all of $A_j$ when $i<j$. There are no
further strict comparisons. In particular $p$ is incomparable with
each $r_i$.

Declare an upper set open if it meets the chain whenever it contains
$p$. This condition holds for the empty set and the whole space and
passes to unions. It passes to finite intersections because any upper
set meeting the chain contains a tail of it. The sets
$$
N_n=X\setminus\{r_i:i<n\}
$$
form a neighbourhood base at $p$. Indeed, each is open, and an open set
containing $p$ contains every $A_j$ and some $r_n$, hence all of $N_n$.
At any other point the principal upper set does not contain $p$, so it
is open and is the smallest open neighbourhood.

## Description

Each $N_n$ [has the homotopy type of a six-point model of the two-sphere](results/tails.md),
yet $N_{n+1}$ [contracts inside $N_n$](lc.md). The space is
[locally simply connected](locally-simply-connected.md) and
[$LC$](lc.md). [No neighbourhood of $p$ is contractible](weakly-locally-contractible.md).

The space is [countable](countable.md), [compact](compact.md) and
[$T_0$](t0.md), with a [countable basis](second-countable.md) of
[compact open sets](compact-open-basis.md).
