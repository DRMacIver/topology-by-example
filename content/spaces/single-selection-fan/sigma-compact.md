---
value: false
status: lean
lean: TopologyByExample.Coloured.not_sigmaCompact
---
Let $K$ be compact. The points $p_n$ form a closed discrete subspace.
Its complement $I$ is open and $\{p_n\}\cup I$ isolates $p_n$
within the subspace. Hence $K$ contains only finitely many $p_n$.
Choose $N$ with $n\le N$ whenever $p_n\in K$.

For each $i$, the set $A_i\cup\{p_{t_i}\}$ is closed. Indeed, for
$n\ne t_i$ its complement contains $p_n$ and misses only finitely
many points of each support of colour $n$ by
[almost disjointness](index.md). If $t_i>N$, intersecting this closed
set with $K$ gives $K\cap A_i$, a compact discrete set, hence a
finite set.

If $K\cap I$ were uncountable, it would meet some support of colour
$N+1$ in infinitely many points. Thus $K\cap I$ is countable and
no countable family of compact sets can cover $I$. $\blacksquare$
