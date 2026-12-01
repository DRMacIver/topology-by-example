---
name: Left ray topology on $\omega+1$
aliases: []
family: right-order-topologies
hypothesis: [countable, has-bot, has-top, reverse-well-ordered, nontrivial]
hypothesis_phrase: the order is countable and conversely well-ordered, has both endpoints, and has at least two elements
order: 10
witness: {X: "(WithTop ℕ)ᵒᵈ"}
witness_proofs:
  countable: "inferInstanceAs (Countable (WithTop ℕ))"
  has-bot: "⟨⊥, isBot_bot⟩"
  has-top: "⟨⊤, isTop_top⟩"
  nontrivial: "inferInstanceAs (Nontrivial (WithTop ℕ))"
example: the ordinal $\omega+1$ in reverse order
example_name: the left ray topology on $\omega+1$
cross_ids:
  steen-seebach: [49]
  pi-base: S000166
construction: base
lean:
  module: TopologyByExample.Spaces.LeftRayOmegaPlusOne
forms:
  subject: the left ray topology on $\omega+1$
references:
  - {source: pi-base, locator: S000166}
---
## Definition

Give the ordinal $\omega+1=\mathbb N\cup\{\omega\}$ the topology generated
by the strict initial segments $[0,\alpha)$, for $\alpha\leq\omega$.
These segments, together with the whole space, are its open sets. Equivalently,
this is the [right order topology](../../families/right-order-topologies/index.md)
on the reversed order of $\omega+1$.

## Description

The space is [infinite](finite.md) and [hereditarily connected](../../families/right-order-topologies/values/hereditarily-connected.md).
It is therefore [not biconnected](../../theorems/hereditarily-connected-biconnected-implies-finite.md).
