---
name: Closed extensions preserve compact coherence
kind: transfer
operator: closed-extension
clauses:
  - [~arg1.k1-space, result.k1-space]
status: lean
lean: TopologyByExample.ClosedExtension.compactlyCoherentSpace
lean_proof: >-
  fun h ↦ @TopologyByExample.ClosedExtension.compactlyCoherentSpace _ _ h
---
## Statement

If the topology of $X$ is [determined by its compact subsets](../properties/k1-space.md), then so is the topology of its [closed extension](../operators/closed-extension.md).

## Proof

Let $p$ be the added point, and let $A$ be a nonempty subset of the extension whose trace on every compact set is
relatively open. Choose $y\in A$. The set $\{p,y\}$ is compact, and an open set containing $y$ contains $p$, so $p\in A$. If
$K\subseteq X$ is compact, then $A\cap K$ is open in $K$. Hence $A\cap X$ is open in $X$, and $A=(A\cap X)\cup\{p\}$ is open.
$\blacksquare$
