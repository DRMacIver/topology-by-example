---
value: false
status: lean
lean: TopologyByExample.CompactTrace.not_selectivelySequential
---
Choose $a_n$ in the [open tail](baire.md)
$\{m\in\mathbb N:m\ge n\}$. Every subsequence has infinite range.
Suppose a subsequence converges to $p$. Split its range into two
infinite parts and retain one that does not belong to $p$.
Split this part again and retain an infinite part $B$ that does
not belong to $F$. Then $B^c$ belongs to both $p$ and $F$,
so $[B^c]$ is an open neighbourhood of $p$. It misses infinitely
many terms of the subsequence, a contradiction. $\blacksquare$
