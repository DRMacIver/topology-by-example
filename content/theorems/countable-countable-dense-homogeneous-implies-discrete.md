---
name: Countable countable dense homogeneous spaces are discrete
kind: implication
hypotheses: [countable, countable-dense-homogeneous]
conclusion: discrete
status: lean
lean: TopologyByExample.SmallSpaces.discreteTopology_of_countable
---
## Statement

Every [countable](../properties/countable.md) space that is [countable dense homogeneous](../properties/countable-dense-homogeneous.md) is [discrete](../properties/discrete.md).

## Proof

Let $X$ be such a space and let $D\subseteq X$ be dense. Both $D$ and $X$ are countable dense subsets of $X$, so there is a homeomorphism $h:X\to X$ with $h(X)=D$. Hence $D=X$. So for each $x\in X$ the set $X\setminus\{x\}$ is not dense. This means that $\{x\}$ is open. $\blacksquare$
