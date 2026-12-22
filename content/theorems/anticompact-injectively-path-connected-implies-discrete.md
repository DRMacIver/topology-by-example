---
name: Every anticompact injectively path connected space is discrete
kind: implication
hypotheses: [anticompact, injectively-path-connected]
conclusion: discrete
status: lean
lean: TopologyByExample.SizeThreeGapResolutions.discreteTopology_of_anticompact_injectivelyPathConnected
---
## Statement

Every [anticompact](../properties/anticompact.md), [injectively path connected](../properties/injectively-path-connected.md) space is [discrete](../properties/discrete.md) (in fact, has at most one point).

## Proof

Suppose $x$ and $y$ are distinct points of an anticompact, injectively path connected space $X$. Then there is an injective continuous path $p : [0,1] \to X$ from $x$ to $y$. Its image $p([0,1])$ is compact as the continuous image of $[0,1]$, yet infinite because $p$ is injective and $[0,1]$ is infinite, contradicting anticompactness. Thus $X$ has at most one point, and is therefore discrete. $\blacksquare$
