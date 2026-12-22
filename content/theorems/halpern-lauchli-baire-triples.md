---
name: 'A positive homogeneous set of triples on a perfect product'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.ParameterizedHL.DiagonalIdeal.baire_triples
---
## Statement

Let $I$ be an ideal on $\mathbb N$ containing the finite sets and
[admitting positive diagonals](almost-disjoint-positive-diagonals.md).
Fix $S\notin I$ and a nonnegative integer $d$. Put
$X=(2^{\mathbb N})^d$.
Let $g\colon\mathbb N^3\times X\to D$ be a colouring by a nonempty
finite set. For each triple suppose the colour classes in $X$ have
the [Baire property](halpern-lauchli-baire-levels.md).

There are a positive $A\subseteq S$, a colour $e$ and nonempty
perfect sets $P_j\subseteq 2^{\mathbb N}$ for $j<d$ such that
$$
g(i,j,k,x)=e
\quad(i<j<k\text{ in }A,\ x\in\prod_{\ell<d}P_\ell).
$$

## Proof

At level $n$ with history $t$, use the colouring given by the first
three elements of $t$ in increasing order, or a fixed colour when
there are fewer than three. Apply the
[Baire level theorem](halpern-lauchli-baire-levels.md) to obtain
$A,e$ and the perfect sets. Given $i<j<k$ in $A$, take
$B=\{i,j\}\cup(A\cap[k,\infty))$. There is a successful level
$n\in B$ above $k$. The first three elements of $B\cap[0,n)$
are $i,j,k$, proving the assertion. $\blacksquare$
