---
name: A space that is pseudometrizable is hereditarily paracompact
kind: implication
hypotheses:
- pseudometrizable
conclusion: hereditarily-paracompact
status: lean
lean: TopologyByExample.ForbiddenTriples.f11_3
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f11_3 _ _ inferInstance hn)
---
## Statement

If a space $X$ [is pseudometrizable](../properties/pseudometrizable.md), then $X$ [is hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

A pseudometric inducing the topology of $X$ restricts to one inducing
the topology of each subspace, since the subspace balls are the traces
of balls centred in the subspace. Thus every subspace is
[paracompact by pseudometrizability](pseudometrizable-implies-paracompact.md). $\blacksquare$
