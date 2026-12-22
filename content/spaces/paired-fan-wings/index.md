---
name: Fan with paired tips and two open wings
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: finite-point-closures, status: lean, lean: TopologyByExample.PairedFan.wings_finite_point_closures}
lean:
  type: TopologyByExample.PairedFan.Wings
  module: TopologyByExample.Spaces.FanClosures
forms:
  subject: the fan with paired tips and two open wings
---
## Definition

Form a fan $X$ with a pair $H$ of hubs and one arm for each $r\in\mathbb R$.
Arm $r$ consists of an endpoint $e_r$, an inner pair $I_r$ and an outer
pair $O_r$. Call the points of $I_r$ and $O_r$ the tips of the arm.
All these sets are disjoint. Specify the least open
neighbourhoods $N(x)$ as follows.

* A point of $I_r$ or $O_r$ has its own pair as least neighbourhood.
* $N(e_r)=\{e_r\}\cup I_r\cup O_r$.
* For either hub, $N(x)=H\cup\bigcup_r I_r$.

A set is open if it contains the least neighbourhood of each of its points.

Take a closed copy $b(X)$ and two open wings $w_0(X),w_1(X)$.
On each side $i$ add a pair $P_i$ of poles and write
$C_i=P_i\cup w_i(X)$. For $U\subseteq X$ put
$D(U)=b(U)\cup w_0(U)\cup w_1(U)$.
The least open neighbourhoods are the bands $D(N(x))$ at $b(x)$,
the sets $w_i(N(x))$ at $w_i(x)$ and the caps $C_i$ at the poles of $P_i$.

## Description

The [closed discrete set of endpoints](countable-extent.md) in the
base has cardinality continuum. Yet every open cover contains
[a subfamily of at most two sets whose union is dense](weakly-lindelof.md).
The space is
[contractible](contractible.md) and has
[finitely many homeomorphism orbits](finitely-many-orbits.md).
