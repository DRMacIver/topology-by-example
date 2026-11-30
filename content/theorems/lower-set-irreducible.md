---
name: In a lower set topology on a downward directed preorder, any two nonempty open sets meet
kind: general
status: lean
lean: Topology.IsLowerSet.irreducibleSpace
---
## Statement

Let $P$ be a set with a *preorder* $\le$ (a reflexive and transitive relation),
with the topology whose open sets are exactly the *lower sets*: the sets $L$ such
that $b \le a$ and $a \in L$ imply $b \in L$. Suppose that $P$ is nonempty and that any two elements of $P$
have a common lower bound. Then any two nonempty open sets of $P$ meet.

## Proof

Let $U$ and $V$ be nonempty open sets, with $a \in U$ and $b \in V$, and let $c$ be
a common lower bound of $a$ and $b$. Since $U$ and $V$ are lower sets, $c \in U$ and
$c \in V$. $\blacksquare$
