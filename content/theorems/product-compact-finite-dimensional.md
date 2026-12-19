---
name: A product of two compact finite-dimensional spaces is finite-dimensional
kind: transfer
operator: product
clauses:
- - ~arg1.compact
  - ~arg2.compact
  - ~arg1.finite-dimensional
  - ~arg2.finite-dimensional
  - result.finite-dimensional
status: lean
lean: TopologyByExample.CWComplexes.coveringDimLe_prod_compact
lean_proof: 'fun h1 h2 h3 h4 ↦ by let := h1; let := h2; obtain ⟨a, ha⟩ := h3.out; obtain ⟨b, hb⟩ := h4.out; exact ⟨⟨_, TopologyByExample.CWComplexes.coveringDimLe_prod_compact ha hb⟩⟩'
---
## Statement

If $X$ and $Y$ are [compact](../properties/compact.md) and
[finite-dimensional](../properties/finite-dimensional.md), then $X \times Y$ is finite-dimensional.

## Proof

Suppose every finite open cover of $X$ has an open shrinking of order at most $a + 1$, and every
finite open cover of $Y$ one of order at most $b + 1$. By compactness, a finite open cover of
$X \times Y$ is refined by finitely many open boxes $V \times W$. Shrinking the covers of $X$ and of
$Y$ formed by the sides of these boxes and taking products gives an open shrinking of the original
cover whose order at each point is at most the product of the two orders, so $X \times Y$ has
covering dimension at most $(a + 1)(b + 1)$. $\blacksquare$
