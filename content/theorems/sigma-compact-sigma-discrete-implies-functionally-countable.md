---
name: Countable real images of σ-compact σ-discrete spaces
kind: implication
hypotheses: [sigma-compact, sigma-discrete]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.FunctionallyCountable.of_sigmaCompact_sigmaDiscrete
---
## Statement

Every [σ-compact](../properties/sigma-compact.md)
[σ-discrete](../properties/sigma-discrete.md) space is
[functionally countable](../properties/functionally-countable.md).

## Proof

Cover the space by countably many compact subspaces. Each is
σ-discrete by restriction and
[strongly star-compact](compact-implies-strongly-star-compact.md)
by compactness. A continuous real function therefore has
[countable range on each piece](strongly-star-compact-sigma-discrete-imply-functionally-countable.md).
Its full range is a countable union of countable sets. $\blacksquare$
