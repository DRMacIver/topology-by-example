---
name: 'T₁ spaces are $d$-spaces'
kind: implication
hypotheses: [t1]
conclusion: d-space
status: lean
lean: TopologyByExample.dSpace_of_t1Space
---
## Statement

Every [T₁](../properties/t1.md) space is a [$d$-space](../properties/d-space.md).

## Proof

Let $X$ be a T₁ space. Then $X$ is T₀, and the specialisation order on $X$ is equality because every singleton is closed. Any nonempty directed subset $D \subseteq X$ is therefore a singleton $\{x\}$, which has least upper bound $x \in D \subseteq \overline{D}$. $\blacksquare$
