---
name: 'Failure of both transversal dichotomies at the constant zero tuple on branches'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy, countably-infinite]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Transversal.DirectedIdeals.power
---
## Statement

Let $I$ be nonempty and take the [family of grids](transversal-directed-mixed.md)
$Y_i$ on $D=\mathbb N^2$ with the hypotheses there. Thus the
[directed groupwise dense ideals](transversal-directed-bounds.md)
have only finite sets in common, each has its sequence of eventual
upper bounds, and the [strips and test indices](transversal-directed-strips.md)
are the same for every grid.

For each $i\in I$ let $c_i:D\to\mathbb N\setminus\{0\}$ be
injective, with the ranges pairwise almost disjoint. Form the
[space $Z$ on these branches](transversal-groupwise-branches.md).
Thus the positive integers are isolated and a set containing $0$
is open exactly when it contains almost all of $c_i[A]$ whenever
$A$ converges to the corner $(0,0)$ in $Y_i$.

At the constant zero tuple of $Z^I$ both the
[full](../properties/full-transversal-dichotomy.md) and
[partial](../properties/partial-transversal-dichotomy.md) transversal
dichotomies fail.

## Proof

Number $D$ by a bijection $b:D\to\mathbb N$ taking $(0,0)$ to $0$.
Carry $Y_i$ to a topology $\tau_i$ on $\mathbb N$ by $b$ and put
$e_i=c_i\circ b^{-1}$. Then $e_i[b[A]]=c_i[A]$, so the prescribed
sets are exactly those for the branches $e_i$ with topologies
$\tau_i$ and common limit $0$.

Map $d\in D$ to $p(d)=(c_i(d))_{i\in I}$. This is injective since
$I$ is nonempty. By the
[diagonal convergence calculation](transversal-groupwise-diagonal.md),
$p[A]$ converges to the constant zero tuple precisely when $b[A]$
converges to $0$ in every $\tau_i$. This means that $A$ converges
to the corner in every $Y_i$. The
[common grid obstruction](transversal-directed-joint.md) now
gives both failures at the specified tuple.
$\blacksquare$
