---
name: Strong KC in regular anticompact meta-Lindelöf T₁ spaces
kind: implication
hypotheses: [regular, t1, anticompact, meta-lindelof]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.StronglyKCCriteria.anticompact_meta
---
## Statement

Every [regular](../properties/regular.md)
[$T_1$](../properties/t1.md)
[anticompact](../properties/anticompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space is
[strongly KC](../properties/strongly-kc.md).

## Proof

Let $A$ be countably compact. Its closure is
[compact by the refinement criterion](countably-compact-closure-point-countable-refinements.md),
hence finite by anticompactness. Thus $A$ is finite, and $T_1$
makes it closed. $\blacksquare$
