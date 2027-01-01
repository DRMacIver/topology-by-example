---
name: 'Simultaneous avoidance of repeated projections below $\mathfrak b$'
kind: general
concerns:
  properties: [alpha-1-5, alpha-2]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Fusion.avoid_collisions
---
## Statement

Let $S_n$ be countably infinite sets converging to $x\in X$.
Suppose $f_i:X\to Y_i$ are continuous maps, $i\in I$, with
$|I|$ below the [bounding number](bounding-dominating-splitting-numbers.md)
$\mathfrak b$. Write
$$
K_i=\bigcap\{U:U\text{ is a neighbourhood of }f_i(x)\}.
$$
There are distinct $b_n\in S_n$ such that for each $i$, after
discarding finitely many $b_n$ and all those with $f_i(b_n)\in K_i$,
the remaining images under $f_i$ are distinct.

## Proof

Choose $a_{nm}\in S_n$ all distinct by listing the pairs $(n,m)$
in a single sequence. At each stage only finitely many points have
been used.

Fix $i,n,M$. Forbid a column $m$ if
$$
 f_i(a_{nm})=f_i(a_{j\ell})\notin K_i
 \quad\text{for some }j<n,\ \ell\le M.
$$
Each forbidden value misses a neighbourhood of $f_i(x)$. Hence
by convergence it occurs only finitely often in the $n$th row.
Let $g_i(n,M)$ bound the finite set of forbidden columns, using
zero if necessary. Code pairs by integers. There is a function
$g$ bounding each $g_i$ outside finitely many pairs.

Set $v(0)=0$ and
$$
 v(n+1)=\max\{v(n),g(n+1,v(n))+1\}.
$$
Choose $b_n=a_{n,v(n)}$. For each $i$, the pairs $(n+1,v(n))$
avoid all exceptional pairs eventually. Monotonicity ensures that
every earlier selected column is at most $v(n)$. Thus from some
stage on no new image outside $K_i$ repeats an earlier one.
$\blacksquare$

In particular, for $T_1$ targets only occurrences of the limit itself
can require infinitely many deletions. The finite initial exceptions
can depend on $i$.

The [product application](alpha-half-products-below-distributivity.md)
repeats every original row infinitely many times before making
these choices.
