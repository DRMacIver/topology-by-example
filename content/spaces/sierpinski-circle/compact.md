---
value: true
status: lean
lean: TopologyByExample.SierpinskiCircle.compactSpace
---
## Proof

Let $\mathcal{U}$ be an open cover of $X$. Then $\{\iota^{-1}(U) : U \in \mathcal{U}\}$ is an open cover of the circle $S^1$. Because $S^1$ is [compact](../circle/compact.md), there is a finite subfamily $\{U_1, \dots, U_k\} \subseteq \mathcal{U}$ whose preimages under $\iota$ cover $S^1$, so $\iota(S^1) \subseteq U_1 \cup \dots \cup U_k$. Choose one member $U_0 \in \mathcal{U}$ containing $d$. Then $\{U_0, U_1, \dots, U_k\}$ is a finite subcover of $\mathcal{U}$ covering $X = \{d\} \cup \iota(S^1)$. $\blacksquare$

Because [compact spaces are countably compact](../../theorems/compact-implies-countably-compact.md), [countably compact spaces are countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md), and [countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md), the space $X$ is countably compact, countably paracompact, and countably metacompact.
