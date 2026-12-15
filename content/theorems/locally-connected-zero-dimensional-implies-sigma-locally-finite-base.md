---
name: Locally connected zero-dimensional spaces have a σ-locally finite base
kind: implication
hypotheses: [locally-connected, zero-dimensional]
conclusion: sigma-locally-finite-base
status: lean
lean: TopologyByExample.LocalBaseBounds.sigmaLocallyFiniteBase
---
## Statement

Every [locally connected](../properties/locally-connected.md) [zero-dimensional](../properties/zero-dimensional.md) space has a [σ-locally finite base](../properties/sigma-locally-finite-base.md).

## Proof

Let $X$ be locally connected and zero-dimensional. Its connected components are open, since $X$ is locally connected. If $U$ is open and $x \in U$, there is an open and closed set $V$ with $x \in V \subseteq U$, and the component of $x$ is a connected set meeting $V$, so it lies in $V \subseteq U$. Hence the components form a base. They are pairwise disjoint and open, so each point has a neighbourhood, its component, meeting only one of them: the family of components is locally finite, and it is a σ-locally finite base on its own. $\blacksquare$
