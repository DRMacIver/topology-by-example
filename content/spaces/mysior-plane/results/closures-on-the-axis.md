---
name: Closures of open sets on the horizontal axis
status: lean
lean: TopologyByExample.MysiorPlane.eventually_axis_mem_closure
order: 1
---
## Statement

Let $A$ be dense in the usual real line, and let $G$ be an open set of the Mysior plane
containing $(a,0)$ for every $a\in A$. Then the set of coordinates $x$ for which
$(x,0)\in\overline G$ contains a countable intersection of dense open subsets of
the usual real line.

## Proof

For each $a\in A$ choose $r_a>0$ so that $U_{r_a}(a)\subseteq G$.
For every positive integer $n$, let
$$
D_n=\bigcup_{a\in A}\bigl(a+1,\ a+1+\min(r_a,1/n)\bigr).
$$
This is a Euclidean open dense set. Indeed, every open interval contains a
point $a+1$ with $a\in A$, and hence also points immediately to its right
in $D_n$.

Take $x\in\bigcap_n D_n$ and $\varepsilon>0$. Choose $n$ with
$1/n<\varepsilon$ and a coordinate $a\in A$ whose interval in $D_n$
contains $x$. Put $t=x-a-1$. Then $0<t<\min(r_a,\varepsilon)$.
The point $(x,t)=(a+1+t,t)$ belongs both to the vertical segment of
$U_\varepsilon(x)$ and to the upper sloping segment of $U_{r_a}(a)\subseteq G$.
Thus every basic neighbourhood of $(x,0)$ meets $G$. $\blacksquare$
