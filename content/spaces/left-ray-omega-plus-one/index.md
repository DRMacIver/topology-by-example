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
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
forms:
  subject: the left ray topology on $\omega+1$
references:
  - {source: pi-base, locator: S000166}
---
## Definition

Give the ordinal $\omega + 1 = \mathbb{N} \cup \{\omega\}$ the topology whose open sets are the strict initial segments $\{s \in \omega + 1 : s < \alpha\}$ for $\alpha \le \omega$ (with $\{s : s < 0\} = \emptyset$) together with the whole space $\omega + 1$. These sets are linearly ordered by inclusion and closed under arbitrary unions (since $\bigcup_{n \in \mathbb{N}} \{s : s < n\} = \{s : s < \omega\}$) and finite intersections, so they form a topology. Equivalently, this is the [right order topology](../../families/right-order-topologies/index.md) on $\omega + 1$ with its order reversed.

## Description

The space is [infinite](finite.md) and [hereditarily connected](../../families/right-order-topologies/values/hereditarily-connected.md). Since [a hereditarily connected biconnected space is finite](../../theorems/hereditarily-connected-biconnected-implies-finite.md), it is not biconnected.
