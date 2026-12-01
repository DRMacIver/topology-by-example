---
name: Dowker's characterization of countable paracompactness
kind: general
status: lean
lean: TopologyByExample.countablyParacompactSpace_iff_normalSpace_prod_unitInterval
concerns:
  properties: [normal, countably-paracompact]
references:
  - {source: willard, locator: "Theorem 21.4"}
---
## Statement

A [normal](../properties/normal.md) space $X$ is
[countably paracompact](../properties/countably-paracompact.md) if and only if
$X\times[0,1]$ is normal.

## Proof

Suppose first that $X\times[0,1]$ is normal. Let $(F_n)$ be a decreasing
sequence of closed subsets of $X$ with empty intersection, and set
$$A=\bigcup_{n\geq0}F_n\times\{1/(n+1)\},\qquad B=X\times\{0\}.$$
The sets forming $A$ are locally finite: if $x\notin F_N$, then
$(X\setminus F_N)\times[0,1]$ meets only terms with index less than $N$.
Thus $A$ and $B$ are disjoint closed sets. Choose an open set $W$ containing
$A$ whose closure misses $B$, and put
$$G_n=\{x:(x,1/(n+1))\in W\}.$$
Each $G_n$ is open and contains $F_n$. If $x$ belonged to every
$\overline{G_n}$, then $(x,1/(n+1))$ would belong to $\overline W$ for every
$n$, and hence so would its limit $(x,0)$, a contradiction. The decreasing
closed-set criterion gives countable paracompactness of $X$.

Conversely, suppose $X$ is normal and countably paracompact. Let $A$ and $B$
be disjoint closed subsets of $X\times[0,1]$. List the finite unions $H_i$ of
a fixed countable basis of $[0,1]$. For each $i$ let $U_i$ consist of the
points $x$ such that the fibre $A_x$ lies in $H_i$ and the fibre $B_x$ misses
$\overline{H_i}$. Compactness of the interval makes each $U_i$ open, because
the projection onto $X$ takes closed subsets of the product to closed sets.
Regularity and compactness of each fibre $A_x$ show that the sets $U_i$ cover
$X$.

Take a locally finite open refinement $(V_j)$ of this cover, choosing for
each $j$ one index $i(j)$ with $V_j\subseteq U_{i(j)}$. Normality gives an
open shrinking $(W_j)$ that still covers $X$ and satisfies
$\overline{W_j}\subseteq V_j$. Then
$$W=\bigcup_j W_j\times H_{i(j)}$$
is open and contains $A$. The family of products is locally finite, so
$$\overline W=\bigcup_j\overline{W_j}\times\overline{H_{i(j)}}.$$
This union misses $B$, by the choice of $U_{i(j)}$. Thus $W$ and the
complement of its closure separate $A$ and $B$.
