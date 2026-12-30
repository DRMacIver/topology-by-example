---
name: Countable extent in hereditarily paracompact extremally disconnected spaces
kind: implication
hypotheses: [t1, extremally-disconnected, hereditarily-paracompact, countable-extent]
conclusion: hereditarily-lindelof
status: lean
lean: TopologyByExample.ExtremalExtent.hereditarilyLindelof
---
## Statement

Every [T₁](../properties/t1.md)
[extremally disconnected](../properties/extremally-disconnected.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
space of [countable extent](../properties/countable-extent.md) is
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

Every open subspace is paracompact, hence
[para-Lindelöf](paracompact-implies-para-lindelof.md). Apply the
[equivalence of cardinal bounds](extremally-disconnected-extent-bounds.md)
with $\kappa=\aleph_0$. $\blacksquare$
