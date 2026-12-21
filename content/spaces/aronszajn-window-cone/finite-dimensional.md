---
value: true
status: lean
lean: TopologyByExample.WindowCone.Concrete.finiteDimensional
---
## Proof

Let $(U_i)_{i<m}$ be a finite open cover of $X$. We give an open
shrinking of multiplicity at most seven, proving that the covering
dimension is at most six.

*Shrinking on a horizontal section.* At height $0<t\le 1$ the section
is a copy of $S=L$ if $t<1$ and of $S=W$ if $t=1$. Both are
[GO-spaces](../../properties/go-space.md), since the intervals of $L$
restrict to convex neighbourhood bases. Thus
[their dimension is at most one](../../theorems/go-space-implies-dim-at-most-one.md).
Shrink the sections of the $U_i$ to an open cover $(A_i^t)_{i<m}$ of
$S$ of multiplicity at most two. As $S$ is open in $L$, the sets
$$
V_i^t=U_i\cap\bigl(A_i^t\times(0,1]\bigr)
$$
are open in $X$. They cover the section at $t$ and have multiplicity
at most two throughout $X$. When $t<1$, compactness of $L$ gives an
open interval $J_t\subseteq(0,1)$ about $t$ such that these sets cover
$L\times J_t$. Indeed, take finitely many open rectangles in their
union covering $L\times\{t\}$ and intersect the vertical intervals.

*Covering all intermediate heights.* Refine the cover $(J_t)_{0<t<1}$
of $(0,1)$ by a countable cover by open intervals $(a_n,b_n)$ with
rational endpoints. Choose $t_n$ with $(a_n,b_n)\subseteq J_{t_n}$ and
put
$$
G_n=(a_n,b_n)\setminus\bigcup_{k<n}[a_k,b_k].
$$
These are disjoint open sets. Every irrational height lies in the
$G_n$ corresponding to the first interval containing it, since it is
not an endpoint. The sets
$$
\bigcup_n\bigl(V_i^{t_n}\cap(L\times G_n)\bigr),\qquad i<m,
$$
therefore cover all irrational heights with multiplicity at most two.
Repeat with endpoints in the countable dense set $\sqrt2+\mathbb Q$
to cover all rational heights in $(0,1)$ with multiplicity at most two.

*Completing the shrinking.* For each $i$ unite the two resulting open
subsets of $U_i$ with $V_i^1$. This covers every positive height with
multiplicity at most six. For one $i$ with $v\in U_i$ retain all of
$U_i$. This covers the apex and increases the multiplicity by at most
one. $\blacksquare$
