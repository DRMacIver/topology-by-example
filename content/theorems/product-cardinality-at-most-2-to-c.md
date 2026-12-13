---
name: A product of two nonempty spaces has cardinality at most $2^{\mathfrak{c}}$ iff both factors do
kind: transfer
operator: product
rule: iff-all
property: cardinality-at-most-2-to-c
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CoreCardinalityTransfers.cardinalityAtMostTwoToContinuum_prod_univ
status: lean
lean: TopologyByExample.CoreCardinalityTransfers.cardinalityAtMostTwoToContinuum_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) if and only if both $X$ and $Y$ have cardinality at most $2^{\mathfrak{c}}$.

## Proof

Put $\kappa = 2^{\mathfrak{c}}$. If $|X| \le \kappa$ and $|Y| \le \kappa$, then $|X \times Y| = |X| \cdot |Y| \le \kappa \cdot \kappa = \kappa$. Conversely, choosing $y_0 \in Y$ gives an injection $x \mapsto (x, y_0)$ from $X$ into $X \times Y$, so $|X| \le |X \times Y| \le \kappa$, and symmetrically $|Y| \le \kappa$. $\blacksquare$
