---
value: true
status: lean
lean: TopologyByExample.TowerFan.alphaOne
---
Let $(B_n)_{n\in\mathbb N}$ be countably infinite sets converging
to the same point. This point must be $p$ since all other points
are isolated. Each $B_n\cup\{p\}$ is compact, as a cover member
containing $p$ covers all but finitely many points of $B_n$.
Thus there is a [support](results/compact-bound.md) $A_{i_n}$
containing all but finitely many points of $B_n$.

Take a [countable ordinal bounding](../omega-one/results/countable-sets-bounded.md)
all the $i_n$, say $j$. Each $A_{i_n}\setminus A_j$ is finite.
Hence $A_j\cap\bigcup_n B_n$ contains all but finitely many
points of each $B_n$. This countably infinite set converges to
$p$ because it lies in $A_j$. $\blacksquare$
