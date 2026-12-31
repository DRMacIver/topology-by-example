---
name: Rectangles meeting a neighbourhood of the diagonal
order: 12
status: lean
lean: TopologyByExample.LabelledCylinders.rectangle_meets
---
## Statement

Let $V\subseteq X\times X$ be open and contain the diagonal, and fix
$m\in\mathbb N$. There is a countable set $S\subseteq A$ such that
$V$ meets $[d]_m\times[e]_m$ whenever the first letters of $d,e$
are distinct and outside $S$.

## Proof

Otherwise we can choose successive pairs $d_j,e_j$ with distinct
first letters for which the rectangle misses $V$. After choosing
a pair, forbid its two first letters in all later pairs. Also forbid
the first letters of every centre of every row whose label occurs in
either word of the pair. As in the [sparse sequence construction](sparse-sequence.md)
this excludes only countably many letters, so the next pair exists.

Interleave the words in their chosen order. The first letters are
distinct and, for each row $s$, only members of one pair can both
contain $\ell_s$ and start with the first letter of a centre of $s$.
Thus the sequence is sparse. With constant lengths $m+1$ it gives a
[prescribed row](prescribed.md) $r$ splitting at $0$.

Since $(p_r,p_r)\in V$, some $V_{r,k}\times V_{r,k}$ lies inside $V$.
Take two consecutive cells of this tail corresponding to a pair
$d_j,e_j$. Their nonempty product lies inside the rectangle that was
chosen to miss $V$, a contradiction. $\blacksquare$
