---
name: 'Collectionwise Hausdorffness of core-compact pseudonormal strongly zero-dimensional spaces with open components and a countable dispersion set'
kind: implication
hypotheses: [pseudonormal, has-countable-dispersion-set, strongly-zero-dimensional, open-components, core-compact]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.QuotientComponentTests.cwh
lean_proof: >-
  @TopologyByExample.QuotientComponentTests.cwh X t
  (TopologyByExample.KolmogorovQuotient.pseudonormal_clauses.2.2.2.2.2.1 h1 h2)
  h3 h4 (.inr h5)
---
## Statement

Let $X$ be a [core-compact](../properties/core-compact.md)
[pseudonormal](../properties/pseudonormal.md) space that is
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
and has [open components](../properties/open-components.md).
If $X$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md),
then $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

At most one point in each indistinguishability class lies outside
the dispersion set, since two such points would form a connected pair.
Hence each class is countable.
Thus the [Kolmogorov quotient is pseudonormal](kolmogorov-quotient-pseudonormal.md).
It is $T_0$ and [core-compact](kolmogorov-quotient-core-compact.md).
It retains [strong zero-dimensionality](kolmogorov-quotient-strongly-zero-dimensional.md)
and [open components](kolmogorov-quotient-open-components.md).
The [closed-point criterion](core-compact-closed-points-open-components-imply-collectionwise-hausdorff.md)
therefore makes it collectionwise Hausdorff.
Now [pass collectionwise Hausdorffness back to $X$](kolmogorov-quotient-collectionwise-hausdorff.md).
$\blacksquare$
