---
name: 'Star covers and compactness in the double-power-continuum single-point indiscrete blow-up'
kind: transfer
operator: single-point-super-blowup
clauses:
  - [~result.strongly-star-compact, arg1.strongly-star-compact]
  - [~arg1.strongly-star-compact, result.strongly-star-compact]
  - [~result.star-compact, arg1.star-compact]
  - [~arg1.star-compact, result.star-compact]
  - [~result.strongly-star-lindelof, arg1.strongly-star-lindelof]
  - [~arg1.strongly-star-lindelof, result.strongly-star-lindelof]
  - [~result.star-lindelof, arg1.star-lindelof]
  - [~arg1.star-lindelof, result.star-lindelof]
  - [~result.compact-bounded, arg1.compact-bounded]
  - [~arg1.compact-bounded, result.compact-bounded]
  - [~result.weakly-compact-bounded, arg1.weakly-compact-bounded]
  - [~arg1.weakly-compact-bounded, result.weakly-compact-bounded]
  - [~result.countably-pracompact, arg1.countably-pracompact]
  - [~arg1.countably-pracompact, result.countably-pracompact]
  - [~result.selectively-pseudocompact, arg1.selectively-pseudocompact]
  - [~arg1.selectively-pseudocompact, result.selectively-pseudocompact]
  - [~result.sequentially-pseudocompact, arg1.sequentially-pseudocompact]
  - [~arg1.sequentially-pseudocompact, result.sequentially-pseudocompact]
  - [~result.selectively-sequentially-pseudocompact, arg1.selectively-sequentially-pseudocompact]
  - [~arg1.selectively-sequentially-pseudocompact, result.selectively-sequentially-pseudocompact]
  - [~result.totally-countably-compact, arg1.totally-countably-compact]
  - [~arg1.totally-countably-compact, result.totally-countably-compact]
  - [~result.omega-bounded, arg1.omega-bounded]
  - [~arg1.omega-bounded, result.omega-bounded]
status: lean
lean: TopologyByExample.CoverDuplications.single_by
---
## Statement

A space $X$ and its [double-power-continuum single-point indiscrete blow-up](../operators/single-point-super-blowup.md)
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

The retraction onto $X$ is surjective and induces the topology of
the blow-up, so its open sets are precisely the inverse images of
the open sets of $X$. This also holds for the empty space.
Apply the [inducing surjection theorem](star-compactness-inducing-surjections.md). $\blacksquare$
