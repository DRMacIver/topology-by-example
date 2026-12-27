---
name: 'Approach from the two sides'
order: 1
status: lean
lean: TopologyByExample.LeftDeletion.Line.neighbourhood
---
## Statement

Each neighbourhood $U$ of $x$ contains $[x,b)$ for some $b>x$
and meets $(a,x)$ for every $a<x$.

## Proof

Choose $(c,b)\setminus F\subseteq U$ with $c<x<b$ and $F$ an
allowed deletion at $x$. Since $F$ lies below $x$, the whole interval
$[x,b)$ remains. Some point of $(\max\{a,c\},x)$ also remains since
this interval is not small at $x$. $\blacksquare$
