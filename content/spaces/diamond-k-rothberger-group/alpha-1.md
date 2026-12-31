---
value: false
status: lean
lean: TopologyByExample.Alpha.DiamondGroup.not_one
lean_proof: TopologyByExample.Alpha.DiamondGroup.not_one required_pos_diamond
---
For each $n$, the countably infinite set
$S_n=\{e_{nk}:k\in\mathbb N\}$ converges to zero by continuity
of its [row map](index.md). Suppose a countable set $A$ converges
to zero and contains all but finitely many points of each $S_n$.

Then $A\cup\{0\}$ is compact, so $A$ is
[contained in one block](results/capture.md) $K$. The
[construction](results/construction.md) leaves an initial row $n$
[rich for $K$](results/detection.md). For arbitrarily large $k$,
a character vanishing on $K$ takes value one at $e_{nk}$.
Each such point is outside $A$, a contradiction.
$\blacksquare$
