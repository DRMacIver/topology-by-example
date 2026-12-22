---
name: "Rational acyclicity and finite fundamental groups in preregular spaces"
kind: implication
hypotheses: [r1, dim-at-most-one, rationally-acyclic]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.KolmogorovQuotient.r1_finite_of_rational
---
## Statement

Let $X$ be a [preregular](../properties/r1.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [rationally acyclic](../properties/rationally-acyclic.md),
then it has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

The [Hausdorff quotient](kolmogorov-quotient-r1.md) by
indistinguishability is a [retract](retract-covering-dimension.md),
so it retains the dimension bound. It is rationally acyclic by
[homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md).
Consequently its fundamental groups are
[finite](weak-hausdorff-dimension-one-rational-finite-pi.md).
The same homotopy equivalence identifies them with those of $X$. $\blacksquare$
