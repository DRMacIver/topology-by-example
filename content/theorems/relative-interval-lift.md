---
name: Extending a lift through an interval coordinate
kind: general
concerns: {properties: [compact, connected, metrizable, t2]}
status: lean
lean: TopologyByExample.HasEndpointCharts.approximate_lift
---
## Statement

Say a compact connected metric space $K$ has **fine charts at $a,b$**
if for every $\delta>0$ there is a continuous surjection
$\psi:K\to[0,1]$ with $\psi(a)=0$, $\psi(b)=1$ and fibres of
diameter less than $\delta$.

Suppose $K$ has fine charts at $a,b$ and let $u:K\to[0,1]$ be
any continuous map with $u(a)=0$ and $u(b)=1$. Let $X$ be compact
Hausdorff with intersecting subcontinua nested. Suppose $v:X\to[0,1]$
is continuous and $\pi:A\to K$ is a continuous lift of $v|_A$ through
$u$ on a subcontinuum $A$ of $X$, with $a\in\pi(A)$.

For every $\varepsilon>0$ there is a continuous extension
$r:X\to K$ of $\pi$ such that
$$
|u(r(x))-v(x)|\le\varepsilon\qquad(x\in X).
$$

## Proof

Consider triples $(u,v,e)$ as above with tolerance $e>0$. For each
$x$ the allowable set
$$
B(x)=\{p\in K:|u(p)-v(x)|\le e\}
$$
is compact and nonempty, since $u$ is onto. For $x\in A$ it contains
$\pi(x)$.

*Refinement.* Given $\delta>0$, choose an integer $n\ge2$ with
$ne>21$. Take a sufficiently fine chart $\psi$ with fibres of
diameter less than $\delta$ so that a
[walk between the coordinates](walks-between-interval-charts.md)
$w:[0,M]\to[0,2n]$ satisfies $|w(M\psi)-2nu|\le10$.

On $A$, the map $w(M\psi\pi)$ differs from $2nv$ by at most $10$.
Extend this difference continuously to $X$ with values in $[-10,10]$
by Tietze's theorem, add it to $2nv$ and clamp to $[0,2n]$.
The result $F$ still differs from $2nv$ by at most $10$, and
$F|_A=w(M\psi\pi)$. The prescribed lift $M\psi\pi$ takes the value
zero. Thus [relative lifting through a walk](relative-walk-lifting.md)
gives $h:X\to[0,M]$ extending $M\psi\pi$, with $|wh-F|\le1$.

Use $u'=\psi$ and $v'=h/M$. Choose $e'>0$ with $Me'\le ne$ so
small that $|\psi(p)-\psi(q)|\le3e'$ implies $d(p,q)<\delta$.
This is possible by compactness of the pairs at distance at least
$\delta$. For $p\in B'(x)$ the $1$-Lipschitz bound for $w$ gives
$$
2n|u(p)-v(x)|\le10+Me'+1+10\le2ne.
$$
Hence $B'(x)\subseteq B(x)$ for every $x$.

*Limit.* Start with $e=\varepsilon$ and repeat the refinement
with $\delta$ tending to zero. For each $x$ the nested allowable
sets have exactly one common point $r(x)$, and this agrees with
$\pi(x)$ on $A$. At any refined stage, when
$|v'(x)-v'(y)|<e'$, the chart values of $r(x),r(y)$ differ by
at most $3e'$. Thus $d(r(x),r(y))<\delta$. Continuity follows
from continuity of the successive $v'$, and the first allowable
sets give the required approximation. $\blacksquare$
