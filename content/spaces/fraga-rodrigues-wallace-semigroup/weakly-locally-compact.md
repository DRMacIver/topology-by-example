---
value: false
status: lean
lean: TopologyByExample.Spaces.FragaRodriguesWallace.wallace_not_weaklyLocallyCompactSpace
---
Every element of $G$ is a difference of two elements of $S$, and $G$ is [countably compact](../fraga-rodrigues-countably-compact-group/countably-compact.md), so [$S$ is dense in $G$](../../theorems/countably-compact-group-dense-submonoid.md). Suppose that $K\subseteq S$ is a compact neighbourhood of $0$ in $S$. Choose an open set $O$ of $G$ with $0\in O$ and $O\cap S\subseteq K$. Since $K$ is closed in the [Hausdorff](../fraga-rodrigues-countably-compact-group/t2.md) space $G$ and $S$ is dense, $O\subseteq\overline{O\cap S}\subseteq K$. So $K$ is a neighbourhood of $0$ in $G$.

The topology of $G$ is induced by homomorphisms into the circle, that is, by an injective homomorphism into a power of the circle, which is a compact group. So $G$ is totally bounded and finitely many translates of $K$ cover $G$. Then $G$ is compact, hence [$\omega$-bounded](../../theorems/compact-implies-omega-bounded.md), but it is [not $\omega$-bounded](../fraga-rodrigues-countably-compact-group/omega-bounded.md). $\blacksquare$
