---
name: Countable P-spaces are Alexandrov-discrete
kind: implication
hypotheses: [countable, p-space]
conclusion: alexandrov
status: lean
lean: TopologyByExample.PSpace.alexandrovDiscrete_of_countable
---
## Statement

Every [countable](../properties/countable.md) [P-space](../properties/p-space.md) is [Alexandrov-discrete](../properties/alexandrov.md).

## Proof

Let $\mathcal{S}$ be a family of open sets. For each point $y$ outside $\bigcap \mathcal{S}$ choose $S_y \in \mathcal{S}$ missing $y$. Then $\bigcap \mathcal{S} = \bigcap_y S_y$ is a countable intersection of open sets, which is open in a P-space. $\blacksquare$
