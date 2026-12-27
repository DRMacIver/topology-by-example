---
name: The δ property for countably many images of one space
kind: general
concerns: {properties: [delta-space]}
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.of_countable_images
---
## Statement

Let $X$ have [the Gerlits–Nagy δ property](../properties/delta-space.md). If $Y$ is the union of the ranges
of a countable family of continuous maps $f_i:X\to Y$, then $Y$ has the same property.

## Proof

Take an open $\omega$-cover $\mathcal U$ of $Y$ and a family $\mathcal L$
containing it and closed under lower limits. For a finite set $I$ of indices put
$$
V_I(A)=\bigcap_{i\in I} f_i^{-1}(A),\qquad A\subseteq Y.
$$
Every finite $F\subseteq X$ lies in some $V_I(U)$ with $U\in\mathcal U$,
by covering $\bigcup_{i\in I} f_i(F)$.

The family of subsets of the $V_I(A)$ with $A\in\mathcal L$ is closed
under lower limits. Indeed, if $x$ eventually belongs to $V_I(A_n)$,
then $f_i(x)$ eventually belongs to $A_n$ for every $i\in I$.
This family contains $X$, either because some $V_I(U)$ equals $X$
or by applying the δ property to the $\omega$-cover of all $V_I(U)$.
Thus some $A\in\mathcal L$ contains every $f_i(X)$ with $i\in I$.

Exhaust the indices by increasing finite sets $I_n$ and take such a member
$A_n$ for each $I_n$. Their lower limit is $Y$, so $Y\in\mathcal L$. $\blacksquare$
