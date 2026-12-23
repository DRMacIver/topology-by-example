---
name: 'A fixed colour on a positive set of indices and a perfect product'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.ParameterizedHL.DiagonalIdeal.baire_rectangle
---
## Statement

Let $I$ be an ideal on $\mathbb N$ containing the finite sets and
[admitting positive diagonals](almost-disjoint-positive-diagonals.md).
Fix $S\notin I$ and a nonnegative integer $d$. Put
$X=(2^{\mathbb N})^d$.
Let $g_n\colon X\to D$ be functions into a fixed nonempty finite set,
with every colour class having the
[Baire property](halpern-lauchli-baire-levels.md).
There are a positive $T\subseteq S$, a colour $e$ and nonempty
perfect sets $P_j\subseteq 2^{\mathbb N}$ for $j<d$ such that
$$
g_n(x)=e\qquad(n\in T,\ x\in\prod_{j<d}P_j).
$$

## Proof

Use the [Baire level theorem](halpern-lauchli-baire-levels.md) with
$g(n,t,x)=g_n(x)$. Take the entire positive set $T$ supplied by the
prescription part of that theorem as the prescribed set. All indices
of $T$ succeed on the input $\theta(T)$. As the colour ignores the
earlier indices, this gives the assertion for $g_n$ itself. $\blacksquare$
