---
name: Discrete connected spaces have at most one point
kind: implication
hypotheses: [discrete, connected]
conclusion: subsingleton
status: lean
lean: subsingleton_of_preconnected_totallyDisconnected
---
## Statement

Every [discrete](../properties/discrete.md), [connected](../properties/connected.md)
space [has at most one point](../properties/subsingleton.md).

## Proof

Let $X$ be discrete and connected. If $X$ is empty there is nothing to prove; otherwise let $x \in X$. The set $\{x\}$ is open, and
so is its complement, since every subset of $X$ is open. Since $X$ is connected,
and $\{x\}$ is nonempty, its complement is empty, so $X = \{x\}$. $\blacksquare$
