---
value: false
status: lean
lean: TopologyByExample.UniformConeCorkscrew.not_locallyConnectedSpace
---
Suppose for contradiction that $C(X)$ is locally connected. Then its open subspace $X \times (0, 1]$ is locally connected. For any open set $U \subseteq X$ and $x \in U$, the connected component of $(x, 1)$ in the open set $U \times (0, 1] \subseteq X \times (0, 1]$ is open in $X \times (0, 1]$; its image under the continuous open first projection $\pi_1 : X \times (0, 1] \to X$ is therefore a connected open neighbourhood of $x$ contained in $U$. Thus $X$ is locally connected.

However, the Tychonoff corkscrew $X$ is [scattered](../tychonoff-corkscrew/scattered.md) and [regular](../tychonoff-corkscrew/regular.md), hence T₁ via [scattered spaces are T₀](../../theorems/scattered-implies-t0.md), [regular spaces are R₀](../../theorems/regular-implies-r0.md), and [R₀ T₀ spaces are T₁](../../theorems/r0-t0-implies-t1.md). It is therefore [totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md). A [locally connected totally disconnected space is discrete](../../theorems/locally-connected-totally-disconnected-implies-discrete.md), which contradicts that $X$ is [not first countable](../tychonoff-corkscrew/first-countable.md). Hence $C(X)$ is not locally connected. $\blacksquare$
