---
value: false
status: lean
lean: TopologyByExample.Balogh.HewittArcs.not_hasCountableDispersionSet
---
Let $D\subseteq X$ be countable. The space $X$ [does not satisfy the countable chain condition](countable-chain-condition.md), so there is an uncountable family of pairwise disjoint nonempty open sets. Only countably many of them meet $D$. So there is a nonempty open set $U$ with $U\cap D=\emptyset$.

Let $C$ be a component of $U$. The space $X$ is [locally path connected](locally-path-connected.md), hence [locally connected](../../theorems/locally-path-connected-implies-locally-connected.md), so $C$ is open in $X$. The space $X$ is T₁ and [connected](../../theorems/strongly-connected-implies-connected.md), and it has more than one point. So no set with exactly one point is open in $X$. Hence $C$ is a connected subset of $X\setminus D$ with more than one point, and $X\setminus D$ is not totally disconnected. $\blacksquare$
