---
name: 'Compact Fréchet–Urysohn closures of countable sets under $\mathsf{PFA}$'
kind: general
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactHausdorff.closure_compact_frechet_of_pfa_t5
concerns:
  properties: [countably-compact, completely-normal, t2, compact, frechet-urysohn, omega-bounded]
references:
  - source: nyikos-soukup-velickovic-1995
    locator: Corollary 1.4, p. 14
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). In a
[countably compact](../properties/countably-compact.md)
[completely normal](../properties/completely-normal.md)
[Hausdorff](../properties/t2.md) space, the closure of every countable
subset is [compact](../properties/compact.md) and
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Let $D$ be countable. Then $\overline D$ is separable since $D$ is dense
in it. This closed subspace is countably compact, since a countable
relative open cover extends to one of the whole space by taking open
representatives and adding the complement of $\overline D$. The subspace
is Hausdorff and [completely normal](subspace-completely-normal.md).
Applying the [separable case](pfa-separable-countably-compact-completely-normal.md)
to $\overline D$ gives both conclusions. $\blacksquare$
