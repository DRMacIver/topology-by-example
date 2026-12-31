---
name: 'Collectionwise Hausdorffness of weakly locally compact pseudonormal projectively Rothberger F-spaces with an abelian homeomorphism group'
kind: implication
hypotheses: [pseudonormal, abelian-homeomorphism-group, f-space, projectively-rothberger, weakly-locally-compact]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.QuotientComponentTests.projected
lean_proof: >-
  @TopologyByExample.QuotientComponentTests.projected X t
  (TopologyByExample.KolmogorovQuotient.pseudonormal_clauses.2.2.1 h1 h2)
  h3 h4 (.inl h5)
---
## Statement

Let $X$ be a [weakly locally compact](../properties/weakly-locally-compact.md)
[pseudonormal](../properties/pseudonormal.md) [F-space](../properties/f-space.md)
that is [projectively Rothberger](../properties/projectively-rothberger.md).
If $X$ has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
then $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Three indistinguishable points would support two noncommuting
transpositions, so each indistinguishability class has size at most two.
Thus the [Kolmogorov quotient is pseudonormal](kolmogorov-quotient-pseudonormal.md).
It is $T_0$ and [weakly locally compact](kolmogorov-quotient-weakly-locally-compact.md).
It inherits the [F-space property](kolmogorov-quotient-f-space.md)
and projective Rothbergerness, since every continuous image of the
quotient is also a continuous image of $X$.
Hence it is [collectionwise Hausdorff](weakly-locally-compact-closed-points-projectively-rothberger-imply-collectionwise-hausdorff.md).
Now [pass collectionwise Hausdorffness back to $X$](kolmogorov-quotient-collectionwise-hausdorff.md).
$\blacksquare$
