---
name: Lindelöf subsets of Hausdorff P-spaces are closed
kind: general
status: lean
lean: TopologyByExample.PSpace.isClosed_of_isLindelof
references:
- source: misra-1972
  locator: Proposition 4.2(a)
concerns:
  properties:
  - p-space
  - t2
  - lindelof
---
## Statement

Every [Lindelöf](../properties/lindelof.md) subset of a Hausdorff [P-space](../properties/p-space.md) is closed.

## Proof

Let $A \subseteq X$ be Lindelöf and let $x \in X \setminus A$. For every $a \in A$, the Hausdorff property supplies disjoint open neighbourhoods $U_a$ of $x$ and $V_a$ of $a$. Because $A$ is Lindelöf, there is a countable subset $C \subseteq A$ with $A \subseteq \bigcup_{a \in C} V_a$. The intersection $\bigcap_{a \in C} U_a$ (taken to be $X$ if $C = \emptyset$) is an open neighbourhood of $x$ in the P-space $X$ disjoint from $A$. Hence $X \setminus A$ is open, so $A$ is closed. $\blacksquare$
