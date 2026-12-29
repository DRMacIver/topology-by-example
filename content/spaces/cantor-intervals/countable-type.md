---
value: false
status: lean
lean: TopologyByExample.CantorIntervals.not_countableType
---
Let $K$ be any compact set containing the
[compact section](contains-cantor-set.md) $x\mapsto(x,0,1)$.
For $x\in C$ and rational $r$ write
$$
H(x,r)=\{(y,p,q):y=x\implies p\le r\}.
$$
This is open. Over $x$ one can use the left endpoint of the given
point as the bound, and elsewhere one can avoid the fibre over $x$.
As $r$ ranges over left endpoints occurring in $K$ over $x$, the
sets $H(x,r)$ form a nested open cover of $K$. By compactness one of
them covers $K$. Thus the fibre has a largest left endpoint $r_x$
in $K$.

Suppose $K$ has a countable base of open neighbourhoods $W_n$.
For each $n$ and rational $r$ put
$$
D_{n,r}=\{x:r_x=r,\ W_n\subseteq H(x,r)\}.
$$
These sets cover $C$ because $H(x,r_x)$ is an open neighbourhood
of $K$.

Each $D_{n,r}$ is discrete. For $x\in D_{n,r}$ take $(x,r,s)\in K$
and a basic neighbourhood $B(x,r,t,U)$ of that point inside $W_n$.
For every $y\in U\setminus\{x\}$ and rational $r<p<s$ the interval
$(y,p,s)$ belongs to $W_n$ and lies outside $H(y,r)$. Hence $U$
meets $D_{n,r}$ only at $x$.

Every discrete subspace of the second countable space $C$ is
countable. This would make $C$ countable, a contradiction.
$\blacksquare$
