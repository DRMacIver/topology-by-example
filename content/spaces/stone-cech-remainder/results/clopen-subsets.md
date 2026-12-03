---
name: Clopen subsets of the remainder
status: lean
lean: TopologyByExample.StoneCechRemainder.exists_basic_eq_of_isClopen
references:
- source: gillman-jerison
  locator: Problem 6S.2–4, pp. 98–99
---
## Statement

Every clopen subset of $\mathbb{N}^*$ is $A^*$ for some $A \subseteq \mathbb{N}$.

## Proof

Let $V \subseteq \mathbb{N}^*$ be clopen. Since $V$ is open and the sets $A^*$ form a base, each $u \in V$ has a basic clopen neighbourhood $A_u^*$ with $u \in A_u^* \subseteq V$. Because $V$ is closed in the [compact](../compact.md) space $\mathbb{N}^*$, $V$ is compact, so finitely many of these neighbourhoods cover $V$, say $V = A_1^* \cup \dots \cup A_k^*$ (taking $k = 0$ if $V = \emptyset$).

Put $A = A_1 \cup \dots \cup A_k$ (with $A = \emptyset$ when $k = 0$). Since an ultrafilter contains a finite union if and only if it contains one of its terms, $A^* = A_1^* \cup \dots \cup A_k^* = V$ (and $\emptyset^* = \emptyset$). $\blacksquare$
