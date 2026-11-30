---
name: A lower set topology is Lindelöf iff the preorder has a countable cofinal subset
kind: general
status: lean
lean: Topology.IsLowerSet.lindelofSpace_iff
concerns:
  properties: [lindelof]
---
## Statement

Let $P$ be a set with a *preorder* $\le$ (a reflexive and transitive relation),
with the topology whose open sets are exactly the *lower sets*: the sets $L$ such
that $a \in L$ and $b \le a$ imply $b \in L$.
Then $P$ is [Lindelöf](../properties/lindelof.md) if and only if there is a countable set $S \subseteq P$ such that every $b \in P$ satisfies $b \le a$ for some $a \in S$.

## Proof

For $a \in P$ the set $\{b : b \le a\}$ is a lower set, by transitivity, so it is
open; and it contains $a$.

*If $P$ is Lindelöf.* The open sets $\{b : b \le a\}$, $a \in P$, cover $P$, so
countably many of them, for $a$ in a countable set $S$, cover $P$. So every $b$
satisfies $b \le a$ for some $a \in S$.

*If such a set $S$ exists.* Let $\mathcal{U}$ be an open cover of $P$, and for each
$a \in S$ choose $U_a \in \mathcal{U}$ containing $a$. Every $b \in P$ satisfies
$b \le a$ for some $a \in S$, and $U_a$ is a lower set containing $a$, so
$b \in U_a$. So the countably many sets $U_a$, $a \in S$, cover $P$.
$\blacksquare$
