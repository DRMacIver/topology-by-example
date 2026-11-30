---
name: A lower set topology on an upward directed preorder is normal
kind: general
status: lean
lean: Topology.IsLowerSet.normalSpace
concerns:
  properties: [normal]
---
## Statement

Let $P$ be a set with a *preorder* $\le$ (a reflexive and transitive relation),
with the topology whose open sets are exactly the *lower sets*: the sets $L$ such
that $a \in L$ and $b \le a$ imply $b \in L$.
Suppose that any two elements of $P$ have a common upper bound. Then $P$ is [normal](../properties/normal.md).

## Proof

The closed sets are the complements of lower sets, that is, the *upper sets*: the
sets $F$ such that $a \le b$ and $a \in F$ imply $b \in F$. Two nonempty closed sets
$F$ and $F'$ meet: for $a \in F$ and $a' \in F'$, a common upper bound $c$ of $a$
and $a'$ lies in both. So of two disjoint closed sets, one is empty, and then
$\emptyset$ and $P$ are disjoint open sets containing them. $\blacksquare$
