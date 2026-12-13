---
name: No hereditarily paracompact space contains a copy of βℕ
kind: implication
hypotheses: [contains-beta-nat]
conclusion: ~hereditarily-paracompact
status: lean
lean: TopologyByExample.containsBetaNat_not_hereditarilyParacompact
---
## Statement

No space that [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md) is [hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

Suppose $X$ is hereditarily paracompact and contains an embedded copy of $\beta\mathbb{N}$. Since $\beta\mathbb{N}$ is Hausdorff, every subspace of $\beta\mathbb{N}$ is Hausdorff and paracompact, hence normal. Therefore $\beta\mathbb{N}$ would be completely normal, contradicting the fact that $\beta\mathbb{N}$ is not completely normal. $\blacksquare$
