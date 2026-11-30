---
name: A lower set topology on a linear order is completely normal
kind: general
status: lean
lean: Topology.IsLowerSet.completelyNormalSpace
concerns:
  properties: [completely-normal]
---
## Statement

Let $P$ be a set with a linear order $\le$, with the topology whose open sets are
exactly the *lower sets*: the sets $L$ such that $a \in L$ and $b \le a$ imply
$b \in L$. Then $P$ is [completely normal](../properties/completely-normal.md).

## Proof

The closed sets are the complements of lower sets, that is, the upper sets, so the
closure of a set $A$ is the set of $b$ with $a \le b$ for some $a \in A$. Let $A$
and $B$ be separated: $\overline{A} \cap B = \emptyset$ and
$A \cap \overline{B} = \emptyset$. If both were nonempty, with $a \in A$ and
$b \in B$, then either $a \le b$, and $b \in \overline{A} \cap B$, or $b \le a$, and
$a \in A \cap \overline{B}$. So one of them is empty, and then $\emptyset$ and $P$
are disjoint open sets containing them. $\blacksquare$
