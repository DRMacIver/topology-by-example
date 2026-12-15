---
name: Countably tight P-spaces are Alexandrov
kind: implication
hypotheses: [countable-tightness, p-space]
conclusion: alexandrov
status: lean
lean: TopologyByExample.PSpace.alexandrovDiscrete_of_countablyTightSpace
---
## Statement

Every [countably tight](../properties/countable-tightness.md) [P-space](../properties/p-space.md) is [Alexandrov](../properties/alexandrov.md). No separation axiom is assumed.

## Proof

Let $\mathcal{S}$ be a family of open sets; we show that $\bigcap \mathcal{S}$ is open by showing that its complement is closed. Let $x$ lie in the closure of the complement, and suppose $x \in \bigcap \mathcal{S}$. By countable tightness there is a countable set $A$ in the complement with $x \in \overline{A}$. For each $a \in A$ choose $U_a \in \mathcal{S}$ with $a \notin U_a$. The set $\bigcap_{a \in A} U_a$ is open, since $X$ is a P-space, and contains $x$, so it meets $A$ in a point $y$. But then $y \in U_y$ and $y \notin U_y$, a contradiction. Hence $x$ lies in the complement. $\blacksquare$
