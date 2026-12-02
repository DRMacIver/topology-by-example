---
name: Closed G-delta sets in finite Sorgenfrey powers
kind: general
status: lean
lean: TopologyByExample.SorgenfreyPower.isGδ_closed_fin
concerns:
  spaces: [sorgenfrey-line, sorgenfrey-plane]
references:
  - {source: heath-michael-1971, locator: "Lemma 2.3, pp. 186–187"}
---
## Statement

For every nonnegative integer $n$, every closed subset of the finite power
$\mathbb S^n$ of the Sorgenfrey line is Gδ.

## Proof

Induct on $n$, starting with the one-point empty product. Suppose the
result holds in dimension $n$. Give one coordinate of $\mathbb S^{n+1}$
the ordinary real topology, leaving the other coordinates unchanged.
This mixed product is homeomorphic to $\mathbb S^n\times\mathbb R$.
By induction and the
[second countable factor theorem](closed-gdelta-product-second-countable.md),
its closed sets are Gδ.

Fix an open $U\subseteq\mathbb S^{n+1}$, and let $U_i$ be its interior in
the mixed topology for coordinate $i$. Each $U_i$ is Fσ in that topology,
hence also in the finer Sorgenfrey topology. Set
$$W_r(x)=\prod_j[x_j,x_j+r),\qquad
A_r=\{x\in U\setminus\bigcup_iU_i:W_r(x)\subseteq U\}.$$
The positive reciprocal-integer widths form a neighbourhood base, so
$$U=\bigcup_iU_i\ \cup\ \bigcup_{m\ge1}A_{1/m}.$$

We show $A_r$ is closed for each $r>0$. Fix $x\notin A_r$, and partition
$A_r$ by the sets $L$ of coordinates in which a point equals $x$. A part
missing $W_r(x)$ is excluded by that neighbourhood. Otherwise choose $z$
in the part and in $W_r(x)$. Intersect $W_r(x)$ with the conditions
$y_i<z_i$ for $i\notin L$; this is still a neighbourhood of $x$.

If $y$ in the same part remained, then $z\in W_r(y)$: on $L$ both points
agree with $x$, and off $L$ one has $y_i<z_i<x_i+r\le y_i+r$.
Since $y\ne x$, some coordinate $i\notin L$ satisfies $y_i<z_i$.
The box $W_r(y)$ with its lower face in coordinate $i$ removed is open
in the mixed topology, contains $z$, and lies in $U$. This puts $z$ in
$U_i$, a contradiction. There are only finitely many parts, so intersecting
these neighbourhoods excludes all of $A_r$.

Thus $U$ is Fσ. Its complement is Gδ, completing the induction.
$\blacksquare$
