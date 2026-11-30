---
name: The Alexandrov topology of the diamond
status: lean
lean: TopologyByExample.SierpinskiSquare.isUpperSet
order: 1
---
## Statement

Order $S$ by $0 \le 1$ and $S \times S$ coordinatewise. Then the open sets of $S \times S$ are
exactly its upper sets: the sets $U$ such that $p \in U$ and $p \le q$ imply $q \in U$.

## Proof

In $S$ the open sets $\emptyset$, $\{1\}$ and $S$ are exactly the upper sets, so the smallest open
set containing a point $a$ is the set $\{x : a \le x\}$ of points above it. In the product, every
open set containing $(a, b)$ contains a box $U \times V$ with $U$ open containing $a$ and $V$ open
containing $b$, and so contains the box $\{x : a \le x\} \times \{y : b \le y\}$, which is itself
open. So this box, the set of points above $(a, b)$ in the coordinatewise order, is the smallest
open set containing $(a, b)$.

A set is open exactly when it contains the smallest open set containing each of its points, that
is, exactly when with each point it contains every point above it: when it is an upper set.
$\blacksquare$
