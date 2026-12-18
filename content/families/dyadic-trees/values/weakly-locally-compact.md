---
property: weakly-locally-compact
value: false
when: [cofinite]
status: lean
lean: TopologyByExample.DyadicTree.cofinite_not_weaklyLocallyCompact
lean_proof: 'by subst F; exact TopologyByExample.DyadicTree.cofinite_not_weaklyLocallyCompact'
---
Let $K$ be a neighbourhood of $(\varepsilon,0)$. An open neighbourhood
inside $K$ contains $(i::\varepsilon,0)$ for all sufficiently large
$i$, and then contains all but finitely many $(j::i::\varepsilon,0)$
for each such $i$. Choose $f:\mathbb N\to\mathbb N$ so that
$x_i=(f(i)::i::\varepsilon,0)\in K$ for all sufficiently large $i$.

Let $W_N$ consist of all points $(s,n)$ except those with
$s=j::i::\varepsilon$, $i\geq N$ and $j\leq f(i)$. This set is open,
since at each word of length one it excludes only finitely many
prefixes, and elsewhere it excludes none. The sets $T_2\cup W_N$
form an increasing open cover of the space. Each misses $x_i$ for
every $i\geq N$, since $c_2(f(i)::i::\varepsilon)=-5$. Thus no
finite subfamily covers $K$. $\blacksquare$
