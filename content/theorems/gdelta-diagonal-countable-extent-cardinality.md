---
name: A $G_\delta$-diagonal and countable extent bound cardinality
kind: implication
hypotheses: [gdelta-diagonal, countable-extent]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.PiBounds.extent_diagonal
lean_proof: "@TopologyByExample.PiBounds.extent_diagonal X t h1 h2"
---
## Statement

Every space of [countable extent](../properties/countable-extent.md) with
a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md) has
[cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Write the diagonal as $\bigcap_n W_n$ with $W_n$ open in $X\times X$.
For each ordered pair of distinct points $x,y$, choose an index $c(x,y)$
with $(x,y)\notin W_{c(x,y)}$.

Suppose $|X|>\mathfrak c$. Apply the
[countable pattern argument](gdelta-points-countable-spread-implies-cardinality-at-most-c.md)
to this colouring. It gives distinct points $x_\alpha$ for
$\alpha<\omega_1$ such that $c(x_\alpha,x_\beta)$ depends only on
$\alpha$ whenever $\alpha<\beta$. Thinning to an uncountable subset
of the indices, we can take this colour to be a fixed $n$.

Every $p\in X$ has a neighbourhood $U$ with $U\times U\subseteq W_n$.
Thus $U$ contains at most one of the retained points. If it contains
one such point $q\ne p$, shrink $U$ so that also
$U\times U\subseteq W_{c(p,q)}$, excluding $q$. The uncountable set
of retained points therefore has no accumulation point, contradicting
countable extent. $\blacksquare$
