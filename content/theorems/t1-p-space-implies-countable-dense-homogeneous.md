---
name: T₁ P-spaces are countable dense homogeneous
kind: implication
hypotheses: [t1, p-space]
conclusion: countable-dense-homogeneous
status: lean
lean: TopologyByExample.PSpace.countableDenseHomogeneousSpace_of_t1Space
---
## Statement

Every [T₁](../properties/t1.md) [P-space](../properties/p-space.md) is [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

Let $D$ be a countable dense subset. Each point $x \notin D$ has the open neighbourhood $\bigcap_{d \in D} (X \setminus \{d\})$, which is open since $X$ is a T₁ P-space, and which misses $D$; this contradicts density. So $D = X$. Thus the only countable dense subset is $X$ and the identity carries any such set to any other. $\blacksquare$
