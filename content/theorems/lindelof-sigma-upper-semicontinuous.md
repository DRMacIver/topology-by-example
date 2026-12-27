---
name: Compact covers indexed by spaces with a countable network
kind: general
concerns: {properties: [lindelof-sigma, countable-network]}
status: lean
lean: TopologyByExample.LindelofSigma.of_upperSemicontinuous
---
## Statement

Let $Y$ have a [countable network](../properties/countable-network.md).
Let $(K_y)_{y\in Y}$ cover $X$ by compact sets. Assume that whenever
$U$ is open in $X$ and $K_y\subseteq U$, there is a neighbourhood $V$ of $y$
in $Y$ such that $K_z\subseteq U$ for all $z\in V$. Then $X$ is a [Lindelöf Σ-space](../properties/lindelof-sigma.md).

## Proof

For each network member $B$ in $Y$ take $\bigcup_{z\in B}K_z$.
Given $K_y\subseteq U$ as above, take the corresponding $V$ and a
network member $B$ with $y\in B\subseteq V$. Its union contains $K_y$
and lies in $U$. $\blacksquare$
