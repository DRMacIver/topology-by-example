---
value: true
status: lean
lean: TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.ultraconnectedSpace
---
## Proof

Every open neighbourhood of $\iota_2(\alpha)$ contains all of $\iota_1(X)$ and every $\iota_2(\beta)$ with $\beta \le \alpha$. Hence $\iota_2(\alpha) \in \overline{\{\iota_1(x)\}}$ for all $x \in X$, and $\iota_2(\max(\alpha, \beta)) \in \overline{\{\iota_2(\alpha)\}} \cap \overline{\{\iota_2(\beta)\}}$. Any two points therefore have intersecting closures, so $Y$ is ultraconnected. $\blacksquare$

Since [ultraconnected spaces are normal](../../theorems/ultraconnected-implies-normal.md), [ultraconnected spaces are strongly connected](../../theorems/ultraconnected-implies-strongly-connected.md), and [ultraconnected spaces are path connected](../../theorems/ultraconnected-implies-path-connected.md), $Y$ is normal, strongly connected, and path connected.
