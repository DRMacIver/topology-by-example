---
name: 'Matching all orbits near an expanding compact set'
kind: general
concerns: {properties: [compact, connected]}
status: lean
lean: TopologyByExample.ExpandsNearFibre.exists_eventually_uniqueOrbitMatching
---
## Statement

Let $P$ be a topological space and $X$ a proper metric space with connected
open balls of positive radius. Let $(b,x)\mapsto F_b(x)$ be continuous
on $P\times X$, with each $F_b:X\to X$ open. Suppose $K_b$ are nonempty
compact subsets of $X$, $F_b^{-1}(K_b)=K_b$, and $b\mapsto K_b$ is
continuous at $a$ for the Hausdorff metric.

Suppose some $p\ge 1$ and $q>1$ have the following property. For every $u\in K_a$,
$$
d(F_b^p(x),F_b^p(y))\ge q\,d(x,y)
$$
throughout a neighbourhood of $(a,u,u)$ in the variables $(b,x,y)$.
For every $\varepsilon>0$ there is a $\delta$ with $0<\delta<\varepsilon$
such that, for all $b$ sufficiently close to $a$, the condition
$$
d(F_a^n(x),F_b^n(y))\le\delta\qquad(n\ge 0)
$$
matches each $x\in K_a$ to exactly one $y\in K_b$ and conversely.

## Proof

*The uniqueness scale.* Compactness gives a number $\rho>0$ such that
the expansion estimate applies for parameters $b$ near $a$ whenever
$x\in K_b$ and $d(x,y)\le\rho$. Indeed cover $K_a$ by finitely many balls
small enough that the estimate holds for both points in the corresponding
tripled balls. Intersect the parameter neighbourhoods and use Hausdorff
continuity. Choose $0<\delta<\min(\varepsilon,\rho/2)$. Two matches for the
same point stay within $2\delta$ of one another at every step. At times $kp$
their separation is at least $q^k$ times their original separation, so they
coincide. This works on either side.

*Existence.* Take parameters $b,d$ near $a$. By the same finite cover argument
there is $r>0$, independent of these parameters, such that for $x\in K_b$
and $d_X(x,y)\le r$ one has
$$
d_X(F_d^p(x),F_d^p(y))\ge q\,d_X(x,y),\qquad
d_X(F_b^j(x),F_d^j(y))\le\delta\quad(0\le j<p).
$$
The second estimate uses joint continuity of finitely many iterates.
With $r$ fixed, shrink the parameter neighbourhood so every point of $K_b$
lies within $r$ of $K_d$, and $d_X(F_b^p(x),F_d^p(x))<(q-1)r$ on $K_b$.
These follow again from Hausdorff continuity at $a$ and compactness of $K_a$.

Apply [shadowing](orbit-shadowing-open.md) to $F_d^p$ on $K_d$ with
$R=qr$ and $s_k=F_b^{kp}(x)$. The match at times $kp$ is within $r$.
The finite block estimate gives the required $\delta$ bound at every time.
Take either $b=a$ or $d=a$. $\blacksquare$
