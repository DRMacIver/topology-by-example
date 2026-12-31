---
name: 'Collectionwise Hausdorffness of core-compact pseudonormal projectively Rothberger F-spaces with no nontrivial convergent sequence'
kind: implication
hypotheses: [pseudonormal, ~has-nontrivial-convergent-sequence, f-space, projectively-rothberger, core-compact]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.QuotientComponentTests.projected
lean_proof: >-
  @TopologyByExample.QuotientComponentTests.projected X t
  ((TopologyByExample.KolmogorovQuotient.pseudonormal_clauses.2.2.2.2.2.2 h1).resolve_left h2)
  h3 h4 (.inr h5)
---
## Statement

Let $X$ be a [core-compact](../properties/core-compact.md)
[pseudonormal](../properties/pseudonormal.md) [F-space](../properties/f-space.md)
that is [projectively Rothberger](../properties/projectively-rothberger.md).
If $X$ has [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md),
then $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Each class of indistinguishable points is finite, since an infinite one would contain an
injective sequence converging to each point of the class.
Thus the [Kolmogorov quotient is pseudonormal](kolmogorov-quotient-pseudonormal.md).
It is $T_0$ and [core-compact](kolmogorov-quotient-core-compact.md).
It inherits the [F-space property](kolmogorov-quotient-f-space.md)
and projective Rothbergerness, since every continuous image of the
quotient is also a continuous image of $X$.
Hence it is [collectionwise Hausdorff](core-compact-closed-points-projectively-rothberger-imply-collectionwise-hausdorff.md).
Now [pass collectionwise Hausdorffness back to $X$](kolmogorov-quotient-collectionwise-hausdorff.md).
$\blacksquare$
