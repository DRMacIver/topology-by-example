---
name: Zero-dimensional locally compact spaces have a basis of compact open sets
kind: implication
hypotheses: [zero-dimensional, locally-compact]
conclusion: compact-open-basis
status: lean
lean: TopologyByExample.prespectralSpace_of_zeroDimensional_of_locallyCompact
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md) [locally compact](../properties/locally-compact.md) space [has a basis of compact open sets](../properties/compact-open-basis.md).

## Proof

Let $U \subseteq X$ be open and $x \in U$. Local compactness yields a compact neighbourhood $K \subseteq U$ of $x$, and zero-dimensionality gives a clopen set $C$ with $x \in C \subseteq \operatorname{int}(K) \subseteq K \subseteq U$. Being closed inside the compact set $K$, the open set $C$ is compact. $\blacksquare$
