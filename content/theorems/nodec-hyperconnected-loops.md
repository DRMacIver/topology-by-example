---
name: Contracting loops through a closed point in a nodec space
kind: general
concerns:
  properties: [nodec, hyperconnected, semilocally-simply-connected]
status: lean
lean: TopologyByExample.NodecSpace.null_of_closed
---
## Statement

Let $x$ be a closed point in a [nodec](../properties/nodec.md)
space $X$. Suppose every other point of the image of a loop
$p\colon [0,1]\to X$ based at $x$ has an open
[hyperconnected](../properties/hyperconnected.md) neighbourhood.
Then $p$ contracts through loops based at $x$.

## Proof

Let $O$ be the union of all hyperconnected open sets.
For any open $V$, the set $O\cap\overline V$ is clopen in $O$.
Indeed, each hyperconnected open set meeting $\overline V$
meets $V$ and is contained in $\overline V$.
Thus every connected subset of $O$ meeting $V$ lies in $\overline V$.

Put $F=p^{-1}(\{x\})$, a closed set containing $0$ and $1$.
For $s\in[0,1]$ write $a(s)=\max(F\cap[0,s])$ and define
$$
g(t,s)=a(s)+\min\{d(s,F),t,1-t\}.
$$
Set $H(0,s)=p(s)$ and $H(t,s)=p(g(t,s))$ for $0<t\le 1$.
This ends at the constant loop and fixes every time in $F$.
Away from $F$ the function $a$ is locally constant, so $H$ is
continuous wherever $s\notin F$ and $t>0$.

At $s\in F$, let $V$ be open about $x$. Its inverse image under $p$
contains a uniform neighbourhood of the compact set $F$.
For $s'$ near $s$ both $s'$ and $g(t,s')$ lie in this neighbourhood,
since $d(g(t,s'),F)\le d(s',F)$.

Finally take $s\notin F$ and $V$ open about $p(s)$.
For $s'$ near $s$ we have $p(s')\in V$ and $s'\notin F$.
When $0<t<1$, the interval $[g(t,s'),s']$ is contained in
$(a(s'),s']$, so its image misses $x$ and lies in $O$.
This connected image meets $V$, and hence lies in $\overline V$.

But $\partial V\setminus\{x\}$ is nowhere dense and therefore closed.
As $(t,s')$ tends to $(0,s)$, the time $g(t,s')$ tends to $a(s)$
and $p(a(s))=x$. Thus $p(g(t,s'))$ eventually avoids that closed set.
For positive $t$ sufficiently near $0$ this puts $H(t,s')$ in $V$,
proving continuity. $\blacksquare$
