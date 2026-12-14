---
name: Products with a closed point preserve closed discrete subsets of cardinality $\mathfrak{c}$
kind: transfer
operator: product
clauses:
  - [~arg1.closed-discrete-continuum, ~arg2.has-closed-point, result.closed-discrete-continuum]
  - [~arg1.has-closed-point, ~arg2.closed-discrete-continuum, result.closed-discrete-continuum]
status: lean
lean: TopologyByExample.GapTransfers.closedDiscreteContinuum_prod_left
lean_proof: "⟨fun h1 h2 ↦ (let _ := h2; TopologyByExample.GapTransfers.closedDiscreteContinuum_prod_left h1), fun h1 h2 ↦ (let _ := h1; TopologyByExample.GapTransfers.closedDiscreteContinuum_prod_right h2)⟩"
---
## Statement

If one factor of a [product](../operators/product.md) $X \times Y$ [contains a closed discrete subset of cardinality $\mathfrak{c}$](../properties/closed-discrete-continuum.md) and the other [has a closed point](../properties/has-closed-point.md), then $X \times Y$ contains a closed discrete subset of cardinality $\mathfrak{c}$.

## Proof

Fixing a closed point $y_0 \in Y$ yields a closed embedding $x \mapsto (x, y_0)$ of $X$ into $X \times Y$, which carries any closed discrete subset of $X$ to one of the same cardinality in $X \times Y$. The symmetric argument handles the second factor. $\blacksquare$
