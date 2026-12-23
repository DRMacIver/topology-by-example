---
value: true
status: lean
lean: TopologyByExample.HofmannLawsonSpace.semiregular_duplicate
---
Write a point of the [Hofmann–Lawson space](../hofmann-lawson-space/index.md) $X$ as $z=(a,y)$. We first show that
every open neighbourhood $W$ of $z$ contains infinitely many points $w$ such that every open set containing $w$
contains $z$. Since $W$ is open, it contains the points $(a,y')$ of $X$ with $y<y'<c$ for some $c>y$. There are
infinitely many of these, because $y'$ ranges over the rationals of $(y,c)$ or over the irrationals of $(y,c)$.
An open set containing $(a,y')$ contains all $(a,y'')\in X$ with $y''<y'$, and so contains $z$.

*Regular open neighbourhoods.* The isolated singletons are open and closed, hence regular open. Let
$B=(U\times\{0,1\})\setminus(F\times\{1\})$ be a basic open set. We show that $\operatorname{int}\overline B=B$. An
isolated point in $\overline B$ belongs to $B$. Suppose that $(z,0)\in\operatorname{int}\overline B$. Then there are
an open neighbourhood $W$ of $z$ and a finite set $G$ with
$(W\times\{0,1\})\setminus(G\times\{1\})\subseteq\overline B$. Choose $w\in W\setminus G$ such that every open set
containing $w$ contains $z$. The isolated point $(w,1)$ lies in $\overline B$, hence in $B$, so $w\in U$. Thus
$z\in U$ and $(z,0)\in B$. $\blacksquare$
