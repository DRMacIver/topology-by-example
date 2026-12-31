---
value: true
status: lean
lean: TopologyByExample.DoubledSigmaCorner.kOneHausdorff
---
First we show that every compact $K\subseteq B$ containing $p$ isolates
$p$. Mark distinct coordinates $j(r)=\{(\{r\},0)\}$ for $r\in\mathbb R$.
If $p$ is nonisolated in $K$, for each $F\in\mathcal F$ we can choose
$x_F\in K\setminus\{p\}$ with $x_F(j(r))=1$ for all $r\in F$.

For every $F$ choose a sequence $u_F$ in $I$ whose range contains the
countable support of $x_F$. The diagonal coordinate
$$
  d=\{(F,n)\in\mathcal F\times\mathbb N:(F,n)\notin u_F(n)\}
$$
differs from each $u_F(n)$ at $(F,n)$. Thus $x_F(d)=0$ for every $F$.
The compact set $K\cap\{x:x(d)=0\}$ still meets every finite collection
of the closed coordinate conditions $x(j(r))=1$ simultaneously.
By compactness it contains a point satisfying all of them. This point
has uncountable support and differs from $p$, contrary to the definition
of $B$.

Now let $L$ be compact in the doubled space. Two points of $L$ with
distinct projections have disjoint neighbourhoods by continuity of
$\pi$. The only remaining pair consists of the two copies of $p$.
Take an open neighbourhood of $p$ meeting the compact set $\pi(L)$
only at $p$. Its copies in the two sheets are open, since in the
opposite sheet the inverse image omits just the closed point $p$.
Their traces on $L$ separate the two copies. $\blacksquare$
