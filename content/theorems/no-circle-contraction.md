---
name: "Contracting a space along its unique arcs"
kind: general
concerns: {properties: [metrizable, separable, connected, locally-path-connected, contractible], spaces: [circle]}
status: lean
lean: TopologyByExample.NoSimpleClosedCurve.contractibleSpace
---
## Statement

A nonempty connected locally path connected separable metrizable space
containing no [simple closed curve](no-circle-unique-arcs.md) is
[contractible](../properties/contractible.md).

## Proof

Fix a metric, a root $a$ and a dense sequence $(q_n)_{n\ge0}$.
Any two distinct points are joined by a path and hence by an arc.
The absence of circles makes this [arc unique](no-circle-unique-arcs.md).
Write $A_x=[a,x]$, taking $A_a=\{a\}$. Put
$$
 L(x)=\sum_{n\ge0}2^{-n}\max_{z\in A_x}\frac{1}{1+d(z,q_n)}.
$$
The arcs vary continuously in the Hausdorff metric. Indeed, if $x,y$
lie in a path connected neighbourhood of small diameter, the arc
$[x,y]$ lies there. Each of $A_x,A_y$ lies in the union of the other
with $[x,y]$, by erasing loops from the concatenation. This proves the
assertion and hence continuity of $L$ by uniform convergence.

If $y\in A_x$ and $y\ne x$, then $A_y\subseteq A_x$. Choose $q_n$
closer to $x$ than to the compact set $A_y$. That summand strictly
increases and none decreases, so $L(y)<L(x)$.
Consequently there is a unique $H(t,x)\in A_x$ at level
$(1-t)L(x)+tL(a)$.

If $(t_i,x_i)\to(t,x)$, the distance from $H(t_i,x_i)$ to the compact
arc $A_x$ tends to zero. Each subsequence therefore has a further
subsequence converging to a point of $A_x$. Its level forces that point
to be $H(t,x)$. Thus $H$ is continuous and contracts the space to $a$. $\blacksquare$
