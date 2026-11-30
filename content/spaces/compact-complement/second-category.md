---
value: false
status: lean
lean: TopologyByExample.CompactComplement.not_not_isMeagre_univ
---
We show that $\mathbb{R}$ is the union of the countably many nowhere dense sets
$[-n, n]$, $n \in \mathbb{N}$.

Every real number lies in some $[-n, n]$. Each $[-n, n]$ is compact in the
Euclidean topology, so it is closed, since
[the closed sets are $\mathbb{R}$ and the Euclidean compact sets](results/closed-sets.md).
Its interior is empty. Indeed, let $V \subseteq [-n, n]$ be open and suppose that
$V$ is nonempty. Then $\mathbb{R} \setminus V$ is compact in the Euclidean topology,
so it is bounded above, by $b$ say. The number $r = \max(b, n) + 1$ is not in
$[-n, n]$, so not in $V$, so $r \le b$, which is false. So the closed set $[-n, n]$
has empty interior, and it is nowhere dense. $\blacksquare$
