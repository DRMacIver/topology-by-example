---
name: 'Star covers and compactness under inducing surjections'
kind: general
concerns:
  properties: [strongly-star-compact, star-compact, strongly-star-lindelof, star-lindelof, compact-bounded, weakly-compact-bounded, countably-pracompact, selectively-pseudocompact, sequentially-pseudocompact, selectively-sequentially-pseudocompact, totally-countably-compact, omega-bounded]
status: lean
lean: TopologyByExample.CoverDuplications.agree
---
## Statement

Suppose $f:X\to Y$ is onto and the open sets in $X$ are precisely
the inverse images of open sets in $Y$. Then $X$ and $Y$
agree on the following properties.

* [Strong star-compactness](../properties/strongly-star-compact.md),
  [star-compactness](../properties/star-compact.md),
  [strong star-Lindelöfness](../properties/strongly-star-lindelof.md)
  and [star-Lindelöfness](../properties/star-lindelof.md).
* [Compact-boundedness](../properties/compact-bounded.md) and
  [weak compact-boundedness](../properties/weakly-compact-bounded.md).
* [Countable pracompactness](../properties/countably-pracompact.md),
  [selective pseudocompactness](../properties/selectively-pseudocompact.md),
  [sequential pseudocompactness](../properties/sequentially-pseudocompact.md)
  and [selective sequential pseudocompactness](../properties/selectively-sequentially-pseudocompact.md).
* [Total countable compactness](../properties/totally-countably-compact.md)
  and [ω-boundedness](../properties/omega-bounded.md).

## Proof

Open covers correspond under inverse image, with all intersections
preserved. This gives the assertions for
[stars of points](point-star-inducing-surjections.md) and
[stars of subfamilies](family-star-inducing-surjections.md).

Both the map and each of its sections are continuous with dense
range. Apply the corresponding criteria for
[compact-boundedness](compact-bounded-inducing-surjections.md),
[weak compact-boundedness](weakly-compact-bounded-inducing-surjections.md),
[countable pracompactness](countably-pracompact-inducing-surjections.md),
[selective](selectively-pseudocompact-inducing-surjections.md),
[sequential](sequentially-pseudocompact-inducing-surjections.md) and
[selective sequential](selectively-sequentially-pseudocompact-inducing-surjections.md)
pseudocompactness.

Compactness of a subset is equivalent to compactness of its image.
This gives the last two assertions by considering
[subsequences in compact sets](totally-countably-compact-inducing-surjections.md)
and [closures of countable sets](omega-bounded-inducing-surjections.md). $\blacksquare$
