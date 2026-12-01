---
name: Clopen subsets of the remainder
status: lean
lean: TopologyByExample.StoneCechRemainder.exists_basic_eq_of_isClopen
references:
- source: gillman-jerison
  locator: Problem 6S.2–4, pp. 98–99
---
## Statement

Every clopen subset of $\mathbb N^*$ is $A^*$ for some $A\subseteq\mathbb N$.

## Proof

Let $V$ be clopen. For each point of $V$, choose a basic clopen neighbourhood contained in $V$. Compactness of $V$ gives a finite subcover. A finite union $A_1^*\cup\cdots\cup A_k^*$ equals $(A_1\cup\cdots\cup A_k)^*$, because an ultrafilter contains a finite union exactly when it contains one of its terms. This also handles $V=\varnothing$ using the empty union. $\blacksquare$
