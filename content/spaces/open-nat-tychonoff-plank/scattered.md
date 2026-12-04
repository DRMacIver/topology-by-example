---
value: true
status: lean
lean: TopologyByExample.OpenNatTychonoffPlank.scatteredSpace
---
## Proof

Both $\omega_1$ (which is [scattered](../omega-one/scattered.md)) and the discrete space $\mathbb{N}$ (since [discrete spaces are scattered](../../theorems/discrete-implies-scattered.md)) are scattered, so their one-point compactifications are scattered (since [the one-point compactification of a scattered space is scattered](../../theorems/one-point-compactification-scattered.md)), and their product $B$ is scattered (since [a product of scattered spaces is scattered](../../theorems/product-scattered.md)).

Let $S \subseteq Y$ be a nonempty subset. We find a point of $S$ isolated in the subspace topology of $S$.

*If $S \cap \iota_1(B)$ is nonempty.* Because $B$ is scattered, the nonempty subset $\iota_1^{-1}(S) \subseteq B$ has a point $x \in \iota_1^{-1}(S)$ and an open neighbourhood $U \subseteq B$ of $x$ such that $U \cap \iota_1^{-1}(S) = \{x\}$. Then $\iota_1(U)$ is an open neighbourhood of $\iota_1(x)$ in $Y$ satisfying $\iota_1(U) \cap S = \{\iota_1(x)\}$, so $\iota_1(x)$ is isolated in $S$.

*If $S \cap \iota_1(B)$ is empty.* Then $S \subseteq \iota_2(\mathbb{N})$, so $\{n \in \mathbb{N} : \iota_2(n) \in S\}$ is a nonempty subset of $\mathbb{N}$. Let $m$ be its least element. Then $U_m = \iota_1(B) \cup \iota_2(\{0, \dots, m\})$ is an open neighbourhood of $\iota_2(m)$ in $Y$ satisfying $U_m \cap S = \{\iota_2(m)\}$, so $\iota_2(m)$ is isolated in $S$. $\blacksquare$
