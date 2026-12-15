---
name: A space that is weakly contractible is nonempty
kind: implication
hypotheses:
- weakly-contractible
conclusion: ~empty-space-property
status: lean
lean: TopologyByExample.ForbiddenTriples.a12_2
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.a12_2 _ _ h1 hn)
---
## Statement

If a space $X$ [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is nonempty](../properties/empty-space-property.md).

## Proof

Nonemptiness is part of the definition of
[weak contractibility](../properties/weakly-contractible.md). $\blacksquare$
