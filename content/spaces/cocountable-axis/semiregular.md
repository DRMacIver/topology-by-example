---
value: true
status: lean
lean: TopologyByExample.CocountableAxis.semiregular
---
For $z\in U$ with $U$ open, it suffices to find an open neighbourhood
$V$ of $z$ with $\operatorname{int}\overline V\subseteq U$. Indeed,
$\operatorname{int}\overline V$ is then a regular open neighbourhood
of $z$.

If $z\in P$, take a bounded open disk $V$ about $z$ with Euclidean
closure in $U\cap P$. Its closure in $X$ cannot contain a neighbourhood
of $p$, since it misses an uncountable part of the horizontal axis.
Hence $\operatorname{int}\overline V\subseteq U$.

Now let $z=p$. Write $F=P\setminus U$ and assume $F\ne\emptyset$,
since otherwise $V=X$ works. With $d$ the distance to a set, put
$$
V=\{p\}\cup\{(x,y):2|y|<d((x,y),F)\}.
$$
The inequality defines an open subset of the plane whose trace on
the axis is exactly that of $U$, since $F$ is closed in $P$.
Thus $V$ is open in $X$.

On $\overline V\cap P$ we have $2|y|\le d((x,y),F)$, so this set
misses every point of $F$ off the axis. If $(x,0)\in F$, then for
every $t\ne0$ we have $d((x,t),F)\le |t|<2|t|$. Thus points outside
$\overline V$ approach $(x,0)$, which therefore lies outside
$\operatorname{int}\overline V$. $\blacksquare$
