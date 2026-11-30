---
value: true
status: lean
lean: TopologyByExample.SingleUltrafilter.extremallyDisconnected_hyperfilter
---
Let $U$ be an open set. We show that $\overline{U}$ is open.

*Case $U \cap \mathbb{N} \in F$.* A set is open if it does not contain $p$, or
if it contains $p$ and its trace on $\mathbb{N}$ is in $F$. The trace of
$\overline{U}$ contains $U \cap \mathbb{N}$, so it is in $F$, and
$\overline{U}$ is open whether or not it contains $p$.

*Case $U \cap \mathbb{N} \notin F$.* Then $U$ is closed, since its trace on
$\mathbb{N}$ is not in $F$, so $\overline{U} = U$ is open. $\blacksquare$

The argument uses only that $F$ is an ultrafilter, not that it is free.
