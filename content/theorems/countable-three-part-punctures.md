---
name: Counting points whose removal leaves three open parts
kind: general
status: lean
lean: TopologyByExample.HomogeneousCuts.countable_cutPoints_ge_three
concerns:
  properties: [connected, separable, countable, has-cut-point]
---
## Statement

Let $X$ be [connected](../properties/connected.md) and
[separable](../properties/separable.md). There are at most countably
many points $x$ for which $X\setminus\{x\}$ can be partitioned into
three nonempty sets open in $X$.

## Proof

Fix a countable dense set $D$. For each such point $x$, choose an ordered
partition $(U_1,U_2,U_3)$ and a point $d_i\in D\cap U_i$ for each $i$.
We show that the triple $(d_1,d_2,d_3)$ determines $x$.

Suppose a different point $y$ gives the same triple, with partition
$(V_1,V_2,V_3)$. Just one $U_i$ contains $y$ and just one $V_i$
contains $x$, so there is an index $i$ for which $y\notin U_i$ and
$x\notin V_i$. Then
$$
U_i\cap V_i=(U_i\cup\{x\})\cap(V_i\cup\{y\}).
$$
Each set on the right is closed, since its complement is the union of
the other two parts of its partition. Thus $U_i\cap V_i$ is open and
closed, contains $d_i$, and omits $x$, contradicting connectedness.
This gives an injection into the countable set $D^3$. $\blacksquare$
