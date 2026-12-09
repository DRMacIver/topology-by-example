---
name: Every finite space has the Scott topology
kind: implication
hypotheses: [finite]
conclusion: scott
status: lean
lean: TopologyByExample.finite_scottTopologySpace
---
## Statement

Every [finite](../properties/finite.md) space [has the Scott topology](../properties/scott.md).

## Proof

Let $X$ be a finite space with specialisation preorder $\le_\tau$. Every open set $U$ is upward-closed under $\le_\tau$. If $D \subseteq X$ is nonempty and directed with least upper bound $s \in U$, then because $D$ is finite, repeated application of directedness yields an element $m \in D$ with $d \le_\tau m$ for all $d \in D$. Then $s \le_\tau m$ by minimality of the upper bound $s$, so $m \in U$ and $U$ meets $D$. Conversely, if $U$ is upward-closed under $\le_\tau$, then for every $x \in U$ the principal upper set $\uparrow x$ equals the finite intersection of all open sets containing $x$, hence is an open neighbourhood of $x$ contained in $U$; thus $U$ is open. $\blacksquare$
