---
name: A product of two nonempty spaces is dyadic iff both factors are
kind: transfer
operator: product
rule: iff-all
property: dyadic
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CompactHausdorff.dyadicSpace_prod
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.dyadicSpace_prod_iff
---
## Statement

The product of two [dyadic](../properties/dyadic.md) spaces is dyadic; when both factors are
nonempty, the converse also holds.

## Proof

If $f_X : \{0, 1\}^I \to X$ and $f_Y : \{0, 1\}^J \to Y$ are continuous surjections, then
$f_X \times f_Y : \{0, 1\}^{I \sqcup J} \to X \times Y$ is a continuous surjection (and if either
factor is empty then so is $X \times Y$). Conversely, when $X$ and $Y$ are nonempty and
$f : \{0, 1\}^I \to X \times Y$ is a continuous surjection, composing $f$ with the two projections
shows that both factors are compact, Hausdorff, and continuous images of $\{0, 1\}^I$.
$\blacksquare$
