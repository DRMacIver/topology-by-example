---
name: Separable ω-bounded spaces are compact
kind: implication
hypotheses: [omega-bounded, separable]
conclusion: compact
status: lean
lean: TopologyByExample.compactSpace_of_omegaBounded_of_separable
---
## Statement

Every [$\omega$-bounded](../properties/omega-bounded.md) [separable](../properties/separable.md) space is [compact](../properties/compact.md).

## Proof

Let $D$ be a countable dense subset of $X$. By $\omega$-boundedness, $\overline{D}$ is compact; since $D$ is dense, $\overline{D} = X$, so $X$ is compact. $\blacksquare$
