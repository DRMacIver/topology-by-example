---
name: 'Pairing powers with rotations in a compact abelian group'
kind: general
status: lean
lean: TopologyByExample.GlasnerStudy.closure_pairs
concerns:
  properties: [compact, admits-topological-group-structure]
  spaces: [circle]
---
## Statement

Suppose $t$ generates a topological group $G$ densely and every
continuous homomorphism from $G$ to the [circle](../spaces/circle/index.md)
is trivial. For each [compact](../properties/compact.md) abelian
topological group $K$ and homomorphism $b:\mathbb Z\to K$,
$$
  G\times\{1\}\ \subseteq\
     \overline{\{(t^n,b(n)):n\in\mathbb Z\}}.
$$

## Proof

The pairs form a subgroup, so their closure is a closed subgroup.
Its first projection contains all powers of $t$, hence is dense.
Apply the [closed subgroup criterion](characterless-horizontal-section.md). $\blacksquare$
