---
name: A product of two nonempty spaces has cardinality at most the continuum iff both factors do
kind: transfer
operator: product
rule: iff-all
property: cardinality-at-most-c
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_prod
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_prod_iff
---
## Statement

If $X$ and $Y$ have [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md),
then so does $X \times Y$; when $X$ and $Y$ are both nonempty, the converse also holds.

## Proof

$|X \times Y| = |X| \cdot |Y| \le \mathfrak{c} \cdot \mathfrak{c} = \mathfrak{c}$. When both
factors are nonempty, fixing points $x_0 \in X$ and $y_0 \in Y$ gives injections
$X \hookrightarrow X \times Y$ and $Y \hookrightarrow X \times Y$, so
$|X|, |Y| \le |X \times Y|$. $\blacksquare$
