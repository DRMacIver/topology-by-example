---
name: 'A uniformly convergent subsequence of Borel maps on a perfect product'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.ParameterizedHL.DiagonalIdeal.uniform_borel
---
## Statement

Let $I$ be an ideal on $\mathbb N$ containing the finite sets and
[admitting positive diagonals](almost-disjoint-positive-diagonals.md).
Fix $S\notin I$ and a nonnegative integer $d$. Put
$X=(2^{\mathbb N})^d$.
For any sequence of Borel maps $f_n\colon X\to K$ into a compact
metric space there are a positive $A\subseteq S$, a map $v\colon X\to K$
and nonempty perfect sets $P_j\subseteq 2^{\mathbb N}$ for $j<d$
such that $f_n\to v$ uniformly on $\prod_{j<d}P_j$ along $A$.

## Proof

Since $K$ is second countable, each map $x\mapsto(f_j(x),f_k(x))$
is Borel. Composing with the distance function gives Borel distance
tests, which [have the Baire property](../glossary/analytic-and-projective-sets.md). Compactness of $K$ supplies a
convergent subsequence along each infinite set of indices at each
point. Apply the [uniform convergence theorem](positive-uniform-convergence.md). $\blacksquare$
