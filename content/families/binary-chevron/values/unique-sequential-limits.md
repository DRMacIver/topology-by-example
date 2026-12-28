---
property: unique-sequential-limits
value: false
when: [single, long]
status: lean
lean: TopologyByExample.BinaryChevron.not_uniqueSequentialLimits
---
Fix $i$ with infinitely many predecessors, and choose distinct predecessors
$j_0,j_1,\ldots$. Let $x_n$ be the full branch with a one at $j_n$ and
zeros elsewhere. Every finite list of bits is eventually all zero.
Thus $(x_n)$ converges to the full zero branch.

It also converges to the zero node $z$ on the strict predecessors of $i$.
The same finite tests work there, and every $x_n$ belongs to $E(z)$
since it disagrees with $z$ at $j_n$. The two limits differ at $i$.
$\blacksquare$
