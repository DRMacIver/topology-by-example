---
name: Alexandrov T₁ spaces are discrete
kind: implication
hypotheses: [alexandrov, t1]
conclusion: discrete
status: lean
lean: instance
cross_ids:
  pi-base: [T000267]
---
## Statement

Every [Alexandrov](../properties/alexandrov.md) [T₁](../properties/t1.md) space is
[discrete](../properties/discrete.md).

## Proof

Let $X$ be Alexandrov and T₁, and let $x \in X$. For every $y \ne x$ the set
$X \setminus \{y\}$ is open, since $X$ is T₁, and it contains $x$. The intersection
of these sets together with $X$ is $\{x\}$, and it is open because $X$ is
Alexandrov. $\blacksquare$
