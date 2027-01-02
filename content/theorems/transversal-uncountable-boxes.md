---
name: 'Positive boxes in a countable power of Cantor space'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
  operators: [countable-power]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Transversal.UncountableCutoff.Rich.positive
---
## Statement

Let $Z=2^{\mathbb N}$ be [Cantor space](../spaces/cantor-set/index.md).
For $S\subseteq Z$, $z\in Z^{\mathbb N}$ and $n\in\mathbb N$ define
the *box* $B_n(z)$ to consist of the tuples $w$ satisfying, for
every $i<n$,
$$
 w_i\restriction n=z_i\restriction n,
 \qquad z_i\notin S\ \Longrightarrow\ w_i=z_i.
$$

Suppose $S$ satisfies the
[condition on isolated points of fibres](transversal-uncountable-graph.md).
Let $\mathcal J$ be any family of subsets of $Z^{\mathbb N}$
containing $\varnothing$, closed under taking subsets and countable
unions, with $Z^{\mathbb N}\notin\mathcal J$. Call a set *positive*
if it lies outside $\mathcal J$.

Then some $z\in Z^{\mathbb N}$ has every box $B_n(z)$ positive.

## Proof

We construct nested closed positive sets indexed by finite binary
words. Along each branch, every coordinate will either become
constant or distinguish the branch from its neighbours.

*Splitting a set.* Write $Q_m(x)$ for the clopen set of tuples
agreeing with $x$ in the first $m$ bits of the first $m$ coordinates.
There are only finitely many such sets at each $m$. Call coordinate
$i$ *free* in $K$ if
$$
 \{x\in K:x_i=v\}\in\mathcal J\qquad\text{for every }v\in Z.
$$
A free coordinate stays free in every subset of $K$.

At a word of length $n$, let $K$ be the closed positive set already
obtained. If $n$ is free in $K$, put $H=K$. Otherwise take as $H$
a positive fibre in $K$ of coordinate $n$. In either case $H$ is
closed and positive.

Within $H$ discard every intersection $H\cap Q_m(x)$ belonging to
$\mathcal J$. Their union belongs to $\mathcal J$ by countability.
Choose $u$ in the remainder. Choose $v$ in the same remainder
with $v_i\ne u_i$ for every $i\le n$ free in $K$. This is possible
because the finitely many additional fibres to avoid belong to
$\mathcal J$.

Choose $m>n$ large enough to include a differing bit of $u_i$
and $v_i$ for each of those free coordinates. Give the two children
the sets $H\cap Q_m(u)$ and $H\cap Q_m(v)$. Both are closed and
positive. Their projections are disjoint in every coordinate
$i\le n$ free in $K$.

*Following a branch.* Start with $Z^{\mathbb N}$ at the empty word.
For $t\in Z$ write $K_n(t)$ for the set at its prefix of length
$n$. The intersection of these nested nonempty closed sets contains
a point $g(t)$ by [compactness](countable-power-compact.md).
It contains only one point, since elements of $K_n(t)$ agree in
the first $n$ bits of the first $n$ coordinates. The same agreement
shows that every $g_i:t\mapsto g(t)_i$ is continuous.

If $i$ is free in $K_i(t)$, then $t$ is isolated in its fibre
under $g_i$. Indeed, any other branch sharing the first $i$ bits
splits from $t$ at a depth $n\ge i$. Coordinate $i$ is still free
there, so the two children have disjoint projections in coordinate
$i$.

*Obtaining the boxes.* Apply the hypothesis on $S$ to the sequence
$(g_i)$ and take the resulting $t$. Put $z=g(t)$. Whenever
$z_i\notin S$, coordinate $i$ could not have been free in $K_i(t)$.
It was therefore fixed at $z_i$ in $K_{i+1}(t)$. Together with the
prefix agreement this gives $K_n(t)\subseteq B_n(z)$ for every $n$.
Each $K_n(t)$ is positive, so each $B_n(z)$ is positive. $\blacksquare$
