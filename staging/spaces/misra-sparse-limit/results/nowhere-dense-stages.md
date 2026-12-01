---
name: Nowhere dense finite stages
status: lean
lean: TopologyByExample.MisraSparse.EnumeratedLimit.nowhere_dense_stage
---
## Statement

For every $n\in\mathbb N$, the subset $j_n(X_n)$ is nowhere dense in $X_\omega$.

## Proof

Every nonempty open stage subset contains a cell in a designated copy. This holds initially in $E_0$. Inductively, an open set meeting the old stage meets such a cell there, and the next successor attachment forces it to meet a fresh cell; an open set meeting a new copy directly also contains a cell of that copy.

Thus every open neighbourhood of an old-stage point meets a genuinely new point at the next stage. If $j_n(X_n)$ had interior, its trace on $X_{n+1}$ would contradict this fact. Its image is [closed](closed-stages.md), so it is nowhere dense. $\blacksquare$
