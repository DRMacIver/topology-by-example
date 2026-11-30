---
name: The new point of a closed extension is dense
kind: general
status: lean
lean: TopologyByExample.ClosedExtension.dense_singleton_point
concerns:
  operators: [closed-extension]
---
## Statement

Let $X^+ = X \cup \{p\}$ be the [closed extension](../operators/closed-extension.md)
of a space $X$. Then $\{p\}$ is dense in $X^+$.

## Proof

Every nonempty open set of $X^+$ contains $p$, by the definition of the
topology. $\blacksquare$

The set $\{p\}$ is also open, so $p$ is an isolated point whose closure is the
whole space.
