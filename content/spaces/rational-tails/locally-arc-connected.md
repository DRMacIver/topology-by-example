---
value: false
status: lean
lean: TopologyByExample.RationalTails.not_localArc
---
Every open neighbourhood of $p$ contains whole lines over a dense
open set of reals, hence contains $(x,0)$ for some irrational $x$.
We show that no [arc](../../properties/arc-connected.md) in $X$
joins $(x,0)$ to $p$.

Suppose $f\colon[0,1]\to X$ were an embedding with $f(0)=(x,0)$
and $f(1)=p$. Fix $0\le t<1$. Since $(t,1]$ is open in $[0,1]$,
some open neighbourhood of $p$ misses $f([0,t])$. This neighbourhood
contains all the lines over a dense open set $W\subseteq\mathbb{R}$.

On $[0,t]$ the path lies in $Y$, so its first coordinate is
continuous. It misses $W$, and hence must be constant by the
intermediate value theorem. It follows that $f([0,1))\subseteq L_x$.
But $X\setminus L_x$ is an open neighbourhood of $p$, since it
contains every rational line and $\mathbb{R}\setminus\{x\}$ is dense
and open. This contradicts continuity at $1$. $\blacksquare$
