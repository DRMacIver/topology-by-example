---
name: 'Trimming finite intersections in a countable array'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.trim
---
## Statement

Let $(S_i)_{i\in\mathbb N}$ and $(E_j)_{j\in\mathbb N}$ be two
sequences of subsets of a set. Suppose that for each $j$ there are
only finitely many indices $i$ for which $S_i\cap E_j$ is infinite.

There is an $A\subseteq\bigcup_i S_i$ containing all but finitely
many points of every $S_i$ such that $A\cap B$ is finite whenever
$B$ meets each $S_i$ in a finite set and $B\setminus E_j$ is
finite for some $j$.

## Proof

From $S_i$ delete each finite intersection $S_i\cap E_j$ with
$j\le i$. Take $A$ to be the union of the remainders. Only finitely
many points were removed from any one row.

Fix $B$ and $j$ as in the statement. A point of $A\cap B\cap E_j$
can come only from a row with $i<j$ or with $S_i\cap E_j$ infinite.
There are finitely many such rows, each meeting $B$ in a finite
set. The points outside $E_j$ belong to the finite set
$B\setminus E_j$. $\blacksquare$
