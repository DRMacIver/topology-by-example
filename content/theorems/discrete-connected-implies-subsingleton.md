---
name: Discrete connected spaces have at most one point
kind: implication
hypotheses: [discrete, connected]
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_discreteTopology_of_preconnectedSpace
---
## Statement

Every [discrete](../properties/discrete.md), [connected](../properties/connected.md)
space [has at most one point](../properties/subsingleton.md).

## Proof

Let $X$ be discrete and connected. If $X$ is empty there is nothing to prove;
otherwise let $x \in X$. Every subset of $X$ is open, so $\{x\}$ and its
complement are both open. Since $X$ is connected and $\{x\}$ is nonempty, the
complement is empty, so $X = \{x\}$. $\blacksquare$
