---
name: Weakly locally compact T1 P-spaces are discrete
kind: implication
status: lean
lean: TopologyByExample.PSpace.discreteTopology_of_weaklyLocallyCompactSpace
references:
- source: misra-1972
  locator: Proposition 4.1 and the following discussion
hypotheses:
- p-space
- t1
- weakly-locally-compact
conclusion: discrete
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md) [T₁](../properties/t1.md) [P-space](../properties/p-space.md) is [discrete](../properties/discrete.md).

## Proof

Let $x \in X$. By weak local compactness, $x$ has a compact neighbourhood $K \subseteq X$, containing some open neighbourhood $U$ of $x$. As a subspace of $X$, $K$ is a T₁ [P-space](p-space-subspace.md) and is compact (hence countably compact), so $K$ is [finite](p-space-countably-compact-finite.md). Because $X$ is T₁, the finite set $K \setminus \{x\}$ is closed in $X$, so $\{x\} = U \setminus (K \setminus \{x\})$ is open in $X$. Thus every singleton is open and $X$ is discrete. $\blacksquare$
