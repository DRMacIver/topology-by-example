---
name: The new point of an open extension is dense
kind: general
status: lean
lean: TopologyByExample.OpenExtension.dense_singleton_point
concerns:
  operators: [open-extension]
---
## Statement

Let $X^+ = X \cup \{p\}$ be the [open extension](../operators/open-extension.md)
of a space $X$. Then $\{p\}$ is dense in $X^+$.

## Proof

Every nonempty open set of $X^+$ contains $p$, by the definition of the
topology. $\blacksquare$

The set $\{p\}$ is also open, so $p$ is an isolated point whose closure is the
whole space.
