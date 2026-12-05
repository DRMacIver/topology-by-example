---
name: Separable Corson compact spaces are metrizable
kind: implication
hypotheses:
- corson-compact
- separable
conclusion: metrizable
status: lean
lean: TopologyByExample.CompactHausdorff.corsonCompact_separable_metrizable
---
## Statement

Every [separable](../properties/separable.md) [Corson compact](../properties/corson-compact.md) space is [metrizable](../properties/metrizable.md).

## Proof

Given an embedding $e : X \to \Sigma(\mathbb{R}^\Gamma)$ and a countable dense set $D \subseteq X$, the union $\Gamma_0 = \bigcup_{d \in D} \operatorname{supp}(e(d))$ is countable. Every coordinate $\gamma \notin \Gamma_0$ vanishes on $D$ and hence on $X$ by continuity. Thus $X$ embeds into the second countable space $\mathbb{R}^{\Gamma_0}$ and is therefore compact, Hausdorff, and second countable, hence metrizable. $\blacksquare$
