---
name: A generic point gives the fixed-point property in finite Cantor–Bendixson rank
kind: implication
hypotheses: [has-generic-point, finite-cantor-bendixson-rank]
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.fixedPointProperty_of_generic_finiteCantorBendixsonRank
---
## Statement

A space of [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md)
with a [generic point](../properties/has-generic-point.md) has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

Write $y\le x$ when $y\in\overline{\{x\}}$. Let $r(x)$ be the largest
$n$ such that $x\in X^{(n)}$. If $y\le x$ and $y\ne x$, then $r(y)>r(x)$.
Indeed, every neighbourhood of $y$ contains $x$. Starting with $y\in X$,
whenever $y\in X^{(k)}$ and $k\le r(x)$, the point $x$ witnesses that
$y$ is non-isolated in $X^{(k)}$, so $y\in X^{(k+1)}$.

Let $f:X\to X$ be continuous. The set $S=\{x:f(x)\le x\}$ contains
the generic point. Continuity preserves the specialisation relation,
so $f(S)\subseteq S$. Choose $x\in S$ with $r(x)$ maximal. If
$f(x)\ne x$, then $r(f(x))>r(x)$, a contradiction. $\blacksquare$
