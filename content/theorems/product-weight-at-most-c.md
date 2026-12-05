---
name: A product of two nonempty spaces has weight at most the continuum iff both factors do
kind: transfer
operator: product
rule: iff-all
property: weight-at-most-c
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CompactHausdorff.weightAtMostContinuum_prod
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.weightAtMostContinuum_prod_iff
---
## Statement

If $X$ and $Y$ have [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md), then so
does $X \times Y$; when $X$ and $Y$ are both nonempty, the converse also holds.

## Proof

Given bases $\mathcal{B}_X$ of $X$ and $\mathcal{B}_Y$ of $Y$ of size at most $\mathfrak{c}$, the
open rectangles $U \times V$ with $U \in \mathcal{B}_X$ and $V \in \mathcal{B}_Y$ form a base of
$X \times Y$ of size at most $\mathfrak{c} \cdot \mathfrak{c} = \mathfrak{c}$. Conversely, when
both factors are nonempty, each factor embeds into $X \times Y$ and therefore inherits a base of
cardinality at most the weight of $X \times Y$. $\blacksquare$
