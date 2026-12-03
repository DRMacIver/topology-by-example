---
value: false
status: lean
lean: TopologyByExample.GolombSpace.not_biconnected
---
## Proof

Partition $X = \mathbb{Z}^+$ into the two subsets
$$
A = \bigcup_{n = 1}^{\infty} \{k \in \mathbb{Z}^+ : n^2 \le k < n^2 + n\}, \qquad
B = \bigcup_{n = 1}^{\infty} \{k \in \mathbb{Z}^+ : n^2 + n \le k < (n + 1)^2\}.
$$
Each of $A$ and $B$ has at least two points (for instance, $1, 4 \in A$ and $2, 3 \in B$).

Both $A$ and $B$ meet every residue class modulo every positive integer. Indeed, given $a \ge 1$ and any integer $b$, let $r \in \{0, 1, \dots, a - 1\}$ satisfy $r \equiv b \pmod a$, and choose a positive multiple $n$ of $a$ with $n > r$. Then $n^2 + r \in A$ and $n^2 + n + r \in B$, and both are congruent to $b$ modulo $a$. Hence both $A$ and $B$ are [connected](results/sets-meeting-all-progressions.md). Because $X = A \cup B$ is a partition into two disjoint connected subsets of size at least $2$, the Golomb space is not biconnected. $\blacksquare$
