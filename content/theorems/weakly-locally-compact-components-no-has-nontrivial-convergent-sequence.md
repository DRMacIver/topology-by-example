---
name: 'Collectionwise Hausdorffness of weakly locally compact pseudonormal strongly zero-dimensional spaces with open components and no nontrivial convergent sequence'
kind: implication
hypotheses: [pseudonormal, ~has-nontrivial-convergent-sequence, strongly-zero-dimensional, open-components, weakly-locally-compact]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.QuotientComponentTests.cwh
lean_proof: >-
  @TopologyByExample.QuotientComponentTests.cwh X t
  ((TopologyByExample.KolmogorovQuotient.pseudonormal_clauses.2.2.2.2.2.2 h1).resolve_left h2)
  h3 h4 (.inl h5)
---
## Statement

Let $X$ be a [weakly locally compact](../properties/weakly-locally-compact.md)
[pseudonormal](../properties/pseudonormal.md) space that is
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
and has [open components](../properties/open-components.md).
If $X$ has [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md),
then $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Each class of indistinguishable points is finite, since an infinite one would contain an
injective sequence converging to each point of the class.
Thus the [Kolmogorov quotient is pseudonormal](kolmogorov-quotient-pseudonormal.md).
It is $T_0$ and [weakly locally compact](kolmogorov-quotient-weakly-locally-compact.md).
It retains [strong zero-dimensionality](kolmogorov-quotient-strongly-zero-dimensional.md)
and [open components](kolmogorov-quotient-open-components.md).
The [closed-point criterion](weakly-locally-compact-closed-points-open-components-imply-collectionwise-hausdorff.md)
therefore makes it collectionwise Hausdorff.
Now [pass collectionwise Hausdorffness back to $X$](kolmogorov-quotient-collectionwise-hausdorff.md).
$\blacksquare$
