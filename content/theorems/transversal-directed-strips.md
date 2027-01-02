---
name: 'Two cofinal families of strips on the grid under $\mathfrak b=\mathfrak d$'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.DirectedIdeals.supply_of_eq
---
## Statement

Write $\mathfrak b,\mathfrak d$ for the
[bounding and dominating numbers](bounding-dominating-splitting-numbers.md).
A *strip* in $\mathbb N^2$ is a set
$$
 B_\xi=\{(n,m)\mid \ell_\xi(n)\le m\le u_\xi(n)\},
$$
where $\ell_\xi,u_\xi:\mathbb N\to\mathbb N$ satisfy
$\ell_\xi(n)\le u_\xi(n)$ for every $n$.

If $\mathfrak b=\mathfrak d$, there are strips
$(B_\xi)_{\xi<\mathfrak b}$ satisfying the three conditions below,
and a set $T\subseteq\mathfrak b$ such that both $T$ and its
complement are [cofinal](../glossary/ordinal-and-cofinality.md)
in $\mathfrak b$.

1. For $\xi<\eta$, eventually $u_\xi(n)<\ell_\eta(n)$.
2. For every $g:\mathbb N\to\mathbb N$, some $\xi$ satisfies
   $g(n)<\ell_\xi(n)$ for all sufficiently large $n$.
3. For every $f:\mathbb N^2\to\mathbb N$, there is a $\xi$ such
   that for each $\eta\ge\xi$,
   $$
     f(n,\ell_\eta(n))\le u_\eta(n)
     \quad\text{for all sufficiently large }n.
   $$
   The threshold for $n$ may depend on $\eta$.

## Proof

*The endpoints.* List a dominating family as
$(h_\xi)_{\xi<\mathfrak b}$. For each $\xi$ take an eventual upper
bound $d_\xi$ for the $h_\nu$ with $\nu\le\xi$. There are fewer
than $\mathfrak b$ of them. Thus any one function is eventually
dominated by each $d_\xi$ from some index onwards.

Fix a bijection $\langle\cdot,\cdot\rangle:\mathbb N^2\to\mathbb N$.
Proceed by recursion as in the
[construction of a scale](bounding-scales.md). Take an eventual
upper bound $v$ for the fewer than $\mathfrak b$ earlier functions
$u_\nu$, using zero at the first step. Put
$$
 \ell_\xi(n)=\max\{v(n)+1,d_\xi(n)\},\qquad
 u_\xi(n)=\max\{\ell_\xi(n),d_\xi(\langle n,\ell_\xi(n)\rangle)\}.
$$
The first condition follows from the choice of $v$ and the second
by applying domination to $g+1$. For the third, apply domination
to the function $\langle n,k\rangle\mapsto f(n,k)$. Each sufficiently
late $d_\eta$ bounds it off a finite set. For fixed $\eta$ the
arguments $\langle n,\ell_\eta(n)\rangle$ are distinct, so only
finitely many exceptions can occur.

*The two families.* Partition the index ordinal into two sets of
cardinality $\mathfrak b$, using $2\cdot\mathfrak b=\mathfrak b$
in cardinal arithmetic. Each is cofinal since every proper initial
segment has smaller cardinality. Take either set for $T$.
$\blacksquare$

Every strip meets each column $\{n\}\times\mathbb N$ in a finite
set. Two different strips have finite intersection, since the first
condition separates them in all but finitely many columns.
$\blacksquare$
