---
name: A six-point retract in every neighbourhood
order: 1
status: lean
lean: TopologyByExample.DescendingSpheres.sphere_retract
---
## Statement

Let $M$ be [McCord's six-point two-sphere](../../mccord-six-point-two-sphere/index.md).
Every neighbourhood $U$ of $p$ admits continuous maps $j:M\to U$ and
$q:U\to M$ with $q j=\mathrm{id}_M$ such that, for some $x\in U$,
each $j(a)$ equals $x$ or lies above or equal to $p$ in the
[specialisation order](../t0.md).

## Proof

Since $U$ contains some $N_m$, it contains all the circles even if
$U$ is not open. Choose $n$ least with $r_n\in U$. Then $U\subseteq N_n$.
Map the two lowest points of $M$ to $p,r_n$ and the
other four points in order to the two pairs of $A_n$. This defines
$j$. The inverse image of an open set is upper in $M$, hence open.
Only $r_n$ lies outside the principal upper set of $p$ in this image.

On $N_n$ define $q$ by inverting $j$ on its image. Send every earlier
$A_i$ to the point labelled $p$ and every later $A_i$ and $r_i$ to
the point labelled $t_n$. This respects the order. Indeed, the earlier
circles map below the whole of $A_n$, and $t_n$ is the only point of
$A_n$ lying below a later circle. Also both $p$ and $r_n$ lie below
$t_n$.

The inverse image of an open set is therefore upper in $N_n$. If it
contains $p$, it contains $t_n$ and hence all $r_i$ with $i>n$, which
have the same image as $t_n$. This proves continuity on $N_n$.
Restricting to $U$ gives the required left inverse. $\blacksquare$
