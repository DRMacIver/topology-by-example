---
name: Gate space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.Gate.model_nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.Gate.model_nontrivial}
lean:
  type: TopologyByExample.Gate.Model
  module: TopologyByExample.Spaces.GateSpace.Transition
forms:
  subject: the gate space
---
## Definition

Start with a nonempty second countable metrizable space $B$ and
a continuous map $p:B\to[0,\infty)^{\mathbb N}$. The **gate space**
$X(B,p)$ is defined below. For the space $X$ considered here take
the [rigid parameter space](../rigid-parameter-space/index.md) and
its projection.

Fix an embedding $e:B\to I^{\mathbb N}$, where $I=[0,1]$.
A point has a radius $r\in I$ and a height $h\in I$. It is represented
by $(r,h,b,\lambda)$, where $b\in B$ and $\lambda\in I^{\mathbb N}$.
Write $x=p(b)$. Require $r(1+x_0)\le1$ when $h<1$.

At intermediate heights $0<h<1$ impose three further conditions.

* Some $\lambda_i$ equals one.
* For each active label $i$, meaning $\lambda_i>0$, require
  $i>x_0$ and $r(1+i+x_i)\le1$.
* For each pair of active labels $i<j$, require $j>x_i$.

Put $a(h)=\min(2h,2-2h)$ and $w_i=a(h)\lambda_i$.
Take the image of the permitted tuples under
$$
(r,h,b,\lambda)\longmapsto
\bigl(r,rh,r(1-h)e(b),(rw_i)_{i\in\mathbb N}\bigr)
$$
with its subspace topology in $\mathbb R^2\times
\mathbb R^{\mathbb N}\times\mathbb R^{\mathbb N}$.

## Description

All points of radius zero give one **apex** $o$. On the **trunk**
$h=1$ only the radius remains. On the lower face $h=0$ at positive
radius the labels disappear but $b$ is retained. The **tip** over
$b$ is the point of that face with the largest allowed radius
$1/(1+x_0)$. At intermediate heights and a fixed positive
radius only finitely many labels can be active.

Decreasing radius [contracts the space](contractible.md) to the apex.
Every neighbourhood of $o$ supports a
[small deformation](../../theorems/gate-space-small-deformations.md)
whose final map misses $o$. Yet no deformation starting at the
identity can [avoid $o$ at every positive time](../../theorems/gate-space-instability.md).
The [punctured gate space](../punctured-gate-space/index.md) is
weakly contractible and does not contract.
