---
name: 'Ultraparacompactness under a countable homeomorphism group in strongly zero-dimensional locally relatively compact pseudonormal spaces with open components'
kind: implication
hypotheses: [pseudonormal, countable-homeomorphism-group, strongly-zero-dimensional, open-components, locally-relatively-compact]
conclusion: ultraparacompact
status: lean
lean: TopologyByExample.QuotientComponentTests.ultra
lean_proof: >-
  @TopologyByExample.QuotientComponentTests.ultra X t
  (TopologyByExample.KolmogorovQuotient.pseudonormal_clauses.2.1 h1 h2)
  h3 h4 h5
---
## Statement

Let $X$ be a [locally relatively compact](../properties/locally-relatively-compact.md)
[pseudonormal](../properties/pseudonormal.md) space that is
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
and has [open components](../properties/open-components.md).
If $X$ has a [countable homeomorphism group](../properties/countable-homeomorphism-group.md),
then $X$ is [ultraparacompact](../properties/ultraparacompact.md).

## Proof

By transposing two indistinguishable points one sees that
each class of indistinguishable points lies in a single countable orbit.
Thus the [Kolmogorov quotient is pseudonormal](kolmogorov-quotient-pseudonormal.md).
It is $T_0$ and [locally relatively compact](kolmogorov-quotient-locally-relatively-compact.md).
It retains [strong zero-dimensionality](kolmogorov-quotient-strongly-zero-dimensional.md)
and [open components](kolmogorov-quotient-open-components.md).
In particular it is weakly locally compact, hence
[collectionwise Hausdorff](weakly-locally-compact-closed-points-open-components-imply-collectionwise-hausdorff.md).
Its [components refine every open cover](open-components-closed-points-ultraparacompact.md).
Now [pass ultraparacompactness back to $X$](kolmogorov-quotient-ultraparacompact.md).
$\blacksquare$
