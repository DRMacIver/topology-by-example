---
name: 'Compactness below $\mathfrak p$ at countable $\pi$-weight'
kind: general
concerns:
  properties: [pseudocompact, completely-regular, countable-pi-weight, compact]
status: lean
lean: TopologyByExample.SmallPseudocompact.compact_of_small
---
## Statement

Every [completely regular](../properties/completely-regular.md)
[pseudocompact](../properties/pseudocompact.md) space of
[countable $\pi$-weight](../properties/countable-pi-weight.md)
and cardinality below the
[pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md)
is [compact](../properties/compact.md).

## Proof

Given an open cover, for each point $x$ choose a neighbourhood
$V_x$ whose closure is contained in one cover member.
By the [finite closures lemma](small-pseudocompact-closures.md)
finitely many of these closures cover the space.
The corresponding cover members form a finite subcover. $\blacksquare$
