---
name: 'Ultraparacompactness under a torsion homeomorphism group in strongly zero-dimensional locally relatively compact pseudonormal spaces with open components'
kind: implication
hypotheses: [pseudonormal, torsion-homeomorphism-group, strongly-zero-dimensional, open-components, locally-relatively-compact]
conclusion: ultraparacompact
status: lean
lean: TopologyByExample.QuotientComponentTests.ultra
lean_proof: >-
  @TopologyByExample.QuotientComponentTests.ultra X t
  (TopologyByExample.KolmogorovQuotient.pseudonormal_clauses.2.2.2.1 h1 h2)
  h3 h4 h5
---
## Statement

Let $X$ be a [locally relatively compact](../properties/locally-relatively-compact.md)
[pseudonormal](../properties/pseudonormal.md) space that is
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
and has [open components](../properties/open-components.md).
If $X$ has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md),
then $X$ is [ultraparacompact](../properties/ultraparacompact.md).

## Proof

Each class of indistinguishable points is finite, since an infinite one would admit a shift
of a copy of the integers, giving a homeomorphism of infinite order.
Thus the [Kolmogorov quotient is pseudonormal](kolmogorov-quotient-pseudonormal.md).
It is $T_0$ and [locally relatively compact](kolmogorov-quotient-locally-relatively-compact.md).
It retains [strong zero-dimensionality](kolmogorov-quotient-strongly-zero-dimensional.md)
and [open components](kolmogorov-quotient-open-components.md).
In particular it is weakly locally compact, hence
[collectionwise Hausdorff](weakly-locally-compact-closed-points-open-components-imply-collectionwise-hausdorff.md).
Its [components refine every open cover](open-components-closed-points-ultraparacompact.md).
Now [pass ultraparacompactness back to $X$](kolmogorov-quotient-ultraparacompact.md).
$\blacksquare$
