---
name: Second countable scattered spaces are countable
kind: implication
hypotheses:
- second-countable
- scattered
conclusion: countable
status: lean
lean: TopologyByExample.PolishSpaces.scattered_secondCountable_countable
---
## Statement

Every [second countable](../properties/second-countable.md) [scattered](../properties/scattered.md) space is [countable](../properties/countable.md).

## Proof

Let $V$ be the union of all countable members of a countable basis $\mathcal{B}$; then $V$ is countable and open. If $X \setminus V$ were nonempty, it would contain a point $x$ isolated in $X \setminus V$, so some $U \in \mathcal{B}$ containing $x$ would satisfy $U \subseteq V \cup \{x\}$ and therefore be countable, forcing $x \in V$, a contradiction. $\blacksquare$
