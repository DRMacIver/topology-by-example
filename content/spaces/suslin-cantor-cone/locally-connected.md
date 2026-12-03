---
value: false
status: lean
lean: TopologyByExample.SuslinCantorCone.Conditional.not_locallyConnectedSpace
---
## Proof

Suppose for contradiction that $X$ is locally connected. Then its open subspace $X \setminus \{v\}$, which is homeomorphic to the open cylinder $C \times (a, b]$, is also locally connected. Since $a < b$, the interval $(a, b]$ is nonempty, so the first projection $C \times (a, b] \to C$ is a continuous open surjection and hence a quotient map.

Every quotient of a locally connected space is locally connected, so the Cantor set $C$ would be locally connected. Since $C$ is totally disconnected, [locally connected, totally disconnected spaces are discrete](../../theorems/locally-connected-totally-disconnected-implies-discrete.md) would force $C$ to be discrete. Because $C$ is compact and [compact discrete spaces are finite](../../theorems/discrete-compact-implies-finite.md), $C$ would be finite, contradicting that $C = \{0, 1\}^{\mathbb{N}}$ is infinite. $\blacksquare$
