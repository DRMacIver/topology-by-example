---
value: true
status: lean
lean: TopologyByExample.LexicographicHilbertCube.completeLinearOrder
---
We show that the lexicographic order on $K = [0, 1]^{\mathbb{N}}$ is complete, i.e., every subset $S \subseteq K$ has a least upper bound and a greatest lower bound.

*Least upper bounds.* If $S = \emptyset$, its least upper bound is $0_K$. Otherwise, define $s = (s_n)_{n \in \mathbb{N}} \in K$ recursively by setting, for each $n \in \mathbb{N}$,
$$
S_n = \{a \in S : a_k = s_k \text{ for all } k < n\},
$$
and defining $s_n = \sup \{a_n : a \in S_n\}$ in $[0, 1]$ if $S_n$ is nonempty, and $s_n = 0$ if $S_n = \emptyset$.

To see that $s$ is an upper bound of $S$, let $a \in S$ with $a \ne s$, and let $n$ be the least index where $a_n \ne s_n$. Then $a \in S_n$, so $S_n$ is nonempty and $a_n \le \sup \{b_n : b \in S_n\} = s_n$, whence $a_n < s_n$ and $a < s$. To see that $s$ is the least upper bound, suppose $u \in K$ satisfies $u < s$, and let $n$ be the least index where $u_n < s_n$. Then $s_n > 0$, so $S_n$ is nonempty and $s_n = \sup \{a_n : a \in S_n\}$. Hence there is $a \in S_n$ with $u_n < a_n$; since $a_k = s_k = u_k$ for all $k < n$, we have $u < a$, so $u$ is not an upper bound of $S$.

*Greatest lower bounds.* The order-reversing bijection $a \mapsto (1 - a_n)_{n \in \mathbb{N}}$ of $K$ onto itself exchanges least upper bounds and greatest lower bounds, so every subset of $K$ also has a greatest lower bound.

Since $K$ carries the order topology of this complete linear order, $K$ is completely linearly orderable. $\blacksquare$

Hence $K$ is compact, since [completely linearly orderable spaces are compact](../../theorems/complete-linearly-orderable-implies-compact.md).
