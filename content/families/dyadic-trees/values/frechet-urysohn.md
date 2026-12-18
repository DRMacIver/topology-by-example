---
property: frechet-urysohn
value: false
when: [cofinite]
status: lean
lean: TopologyByExample.DyadicTree.cofinite_not_frechet
lean_proof: 'by subst F; exact TopologyByExample.DyadicTree.cofinite_not_frechet'
---
Write $x_{ij}=(j::i::\varepsilon,0)$. Every open neighbourhood of
$o=(\varepsilon,0)$ contains $(i::\varepsilon,0)$ for all but finitely
many $i$, and for each such $i$ it contains $x_{ij}$ for all but
finitely many $j$. Thus $o$ lies in the closure of $\{x_{ij}:i,j\in\mathbb N\}$.

Suppose a sequence of these points converges to $o$. For each $i$,
the points $(s,n)$ whose words omit $i$ form an open neighbourhood of
$o$, since only the prefix $i$ is excluded at each step. Hence only
finitely many terms have first index $i$. Let $f(i)$ be the largest
second index among them, or zero if there are none.

Take all points $(s,n)$ except those with $s=j::i::\varepsilon$ and
$j\leq f(i)$. This is an open neighbourhood of $o$. The only
restriction on children occurs at words $i::\varepsilon$, where it
excludes finitely many prefixes. Yet this neighbourhood misses every
term of the sequence. $\blacksquare$
