---
name: Continuous extension with local convex bounds
kind: general
concerns: {properties: [metrizable, paracompact]}
status: lean
lean: TopologyByExample.exists_controlled_extension
---
## Statement

Let $S$ be closed in a metric space $(Z,d)$ and let $v:S\to E$
be continuous, where $E$ is a real normed space. There is a
continuous extension $u:Z\to E$ such that for every $x\in S$
and $y\in Z$, the value $u(y)$ lies in every convex set containing
$$
 \{v(a):a\in S,\ d(a,x)\leq 4d(y,x)\}.
$$

## Proof

If $S$ is empty, take $u=0$. Otherwise put $W=Z\setminus S$ and
write $\delta(y)=d(y,S)$. For each $a\in S$ the set
$$
 U_a=\{y\in W:d(y,a)<3\delta(y)\}
$$
is open, and these sets cover $W$ since $\delta$ is positive there.
By [paracompactness of metric spaces](metrizable-implies-paracompact.md)
take a locally finite open refinement $(V_i)_{i\in I}$ covering
$W$, with $V_i\subseteq U_{a_i}$.

For $y\in W$ let $b_i(y)=d(y,W\setminus V_i)$, using the constant
one if $V_i=W$. The $b_i$ are continuous, strictly positive on $V_i$
and zero elsewhere. Put
$$
 u(y)=\frac{\sum_i b_i(y)v(a_i)}{\sum_i b_i(y)}
 \quad(y\in W),\qquad u|_S=v.
$$
The sums are locally finite and the denominator is positive on $W$,
so $u$ is continuous there.

Fix $x\in S$. Each nonzero weight at $y\in W$ uses a point satisfying
$$
 d(a_i,x)\leq d(a_i,y)+d(y,x)<3\delta(y)+d(y,x)\leq4d(y,x).
$$
The convex bound follows. At $y\in S$ it follows directly from
$u(y)=v(y)$. Given a ball about $v(x)$, continuity of $v$ places
the prescribed values within that ball on some relative ball of
radius $r>0$ about $x$. Convexity then puts $u(y)$ in the same ball
whenever $d(y,x)<r/4$. This proves continuity at $x$. $\blacksquare$
