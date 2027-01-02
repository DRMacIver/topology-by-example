---
name: 'Fast dominating scales under $\mathfrak b=\mathfrak d$'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.Band.exists_fast
---
## Statement

Write $\mathfrak b$ and $\mathfrak d$ for the
[bounding and dominating numbers](bounding-dominating-splitting-numbers.md),
and $\le^*$ for eventual domination. Call a family
$(f_i)_{i<\mathfrak b}$ of functions $\mathbb N\to\mathbb N$
a *fast dominating scale* if it has the following properties.

* Each $f_i$ is strictly increasing.
* If $i<j$, then $f_i(n)<f_j(n)$ for all sufficiently large $n$.
* Every $h:\mathbb N\to\mathbb N$ satisfies $h\le^* f_i$ for some $i$.
* For every $g:\mathbb N^2\to\mathbb N$ there is an $i$ such that
  for each $j\ge i$ and all sufficiently large $n$,
  $$
    k\le f_j(n)\quad\Longrightarrow\quad g(n,k)\le f_j(n+1).
  $$
  The threshold for $n$ may depend on $j$.

If $\mathfrak b=\mathfrak d$, there exists a fast dominating scale.

## Proof

*The first three conditions.* Enumerate a dominating family as
$(h_i)_{i<\mathfrak b}$, using $\mathfrak b=\mathfrak d$.
As in the [construction of a $\mathfrak b$-scale](bounding-scales.md),
choose strictly increasing $u_i:\mathbb N\to\mathbb N$ by recursion.
At stage $i$ the earlier functions have a common eventual upper
bound $v_i$ because there are fewer than $\mathfrak b$ of them.
At each $n$, choose $u_i(n)$ larger than $h_i(n)$, $v_i(n)$
and all previously chosen values of $u_i$. This gives the first
three conditions for $(u_i)$.

*Iteration.* Set $f_i(n)=u_i^{n+1}(n)$, where the exponent denotes
iteration. Since $u_i(t)\ge t$, we have
$$
 n\le u_i(n)\le f_i(n)\le u_i(f_i(n))< f_i(n+1).
$$
The strict inequality compares $n+2$ iterations starting at $n$ and
$n+1$. Thus the new functions are strictly increasing and the family
still dominates. For $i<j$, take $n$ large enough that $u_i(t)<u_j(t)$
for all $t\ge n$. All intermediate arguments are at least $n$.
Induction on the number of iterations, using monotonicity of $u_j$,
gives $f_i(n)<f_j(n)$.

*The bound for two variables.* Given $g$, put
$G(t)=\max\{g(a,b)\mid a,b\le t\}$. Choose $i$ with $G\le^*u_i$.
For each $j\ge i$ we have $G\le^*u_j$. Since $n\le f_j(n)$, for
all sufficiently large $n$ and all $k\le f_j(n)$ we obtain
$$
 g(n,k)\le G(f_j(n))\le u_j(f_j(n))<f_j(n+1).
$$
This is the remaining condition. $\blacksquare$
