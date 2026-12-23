---
name: 'Uniform convergence on a perfect product along a positive set'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.ParameterizedHL.DiagonalIdeal.uniform_levels
---
## Statement

Let $I$ be an ideal on $\mathbb N$ containing the finite sets and
[admitting positive diagonals](almost-disjoint-positive-diagonals.md).
Fix $S\notin I$ and a nonnegative integer $d$. Put
$X=(2^{\mathbb N})^d$.
Let $f_n\colon X\to K$ take values in a metric space $(K,\rho)$.
Suppose that for all $i,j,k\in\mathbb N$ the set
$$
\{x:\rho(f_j(x),f_k(x))<1/(i+1)\}
$$
has the [Baire property](halpern-lauchli-baire-levels.md).
For each $x\in X$ suppose every infinite $Y\subseteq S$ contains
an infinite subsequence of indices along which $f_n(x)$ converges
in $K$.

There are a positive $A\subseteq S$, nonempty perfect sets
$P_j\subseteq 2^{\mathbb N}$ for $j<d$ and a map $v\colon X\to K$
such that $f_n\to v$ uniformly on $P=\prod_{j<d}P_j$ along $A$.

## Proof

Colour $(i,j,k,x)$ by the truth of the displayed inequality.
Both classes have the Baire property, since the complement of an
open set differs from its interior by a nowhere dense set.
Apply the [theorem on triples](halpern-lauchli-baire-triples.md)
to get $A$ and $P$ with constant colour for increasing triples in
$A$ and all $x\in P$. Fix $i\in A$ and one $x\in P$.
A convergent subsequence at $x$ along indices in $A$ supplies two
terms with indices $k>j>i$ at distance less than $1/(i+1)$.
Thus the inequality holds throughout.

For each $x\in X$ choose a subsequential limit $v(x)$ along $A$.
For $i<j$ in $A$ and $x\in P$, letting $k$ tend to infinity along
the chosen subsequence gives $\rho(f_j(x),v(x))\le 1/(i+1)$.
Since $A$ is unbounded, these bounds prove uniform convergence. $\blacksquare$
