---
name: Contracting a map by a curve tending to every value
kind: general
concerns: {properties: [contractible, weakly-contractible]}
status: lean
lean: TopologyByExample.CommonLimit.nullhomotopic
---
## Statement

Let $f:Y\to X$ be continuous. Suppose a continuous curve
$g:\mathbb R\to X$ satisfies $g(s)\to f(y)$ as $s\to+\infty$
for every $y\in Y$. Then $f$ is homotopic to a constant map.

## Proof

Put
$$
 H(t,y)=
 \begin{cases}
 f(y) & t=0,\\
 g(1/t) & 0<t\leq1.
 \end{cases}
$$
At positive times this is continuous by composition. Given an open
neighbourhood $U$ of $f(y)$, take $T>0$ such that $g(s)\in U$
for all $s\geq T$. At time zero the whole neighbourhood
$f^{-1}(U)$ of $y$ maps into $U$, and at times
$0<t\leq\min(1,1/T)$ the entire space maps into $U$.
This gives continuity at $(0,y)$. At time one the map is
constant with value $g(1)$. $\blacksquare$
