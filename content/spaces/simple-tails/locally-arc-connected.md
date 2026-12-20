---
value: false
status: lean
lean: TopologyByExample.SimpleTails.not_localArc
---
Every open neighbourhood of $p$ contains some $(b,0)$ with $b\in B$.
Indeed, every nonempty basic open set in $E$ is uncountable since
it leaves all but finitely many coordinates unrestricted. Thus
the closed countable exceptional set $K$ has dense open complement.
This complement meets $B$, since truncating any sequence to its
first $n$ terms and extending by zeros gives approximations in $B$
converging to it.

Suppose there were an [arc](../../properties/arc-connected.md)
$f\colon[0,1]\to X$ from $(b,0)$ to $p$. For $0\le t<1$ the image
$f([0,t])$ lies in $Y$ and misses some open neighbourhood of $p$,
since $f$ is an embedding. Its projection onto $E$ therefore lies
in a countable set. Each real coordinate of this projection is
constant by the intermediate value theorem. Hence
$f([0,1))\subseteq L_b$.

But $X\setminus L_b$ is an open neighbourhood of $p$, taking
$K=\{b\}$ in the first condition and using $b\in B$ in the second.
This contradicts continuity at $1$. $\blacksquare$
