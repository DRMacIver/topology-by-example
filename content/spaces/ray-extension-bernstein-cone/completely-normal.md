---
value: true
status: lean
lean: TopologyByExample.RayExtensionBernsteinCone.completelyNormalSpace
---
## Proof

Let $C, D \subseteq Y$ be separated subsets, meaning $\overline{C} \cap D = \emptyset$ and $C \cap \overline{D} = \emptyset$. If $C = \emptyset$, the open sets $\emptyset$ and $Y$ separate $C$ and $D$; if $D = \emptyset$, the open sets $Y$ and $\emptyset$ separate them. Assume now that $C$ and $D$ are both nonempty.

We show that $C \cup D \subseteq \iota_1(X)$. Suppose for a contradiction that $\iota_2(r) \in C$ for some $r \in \mathbb{R}$, and pick any $d \in D$. If $d = \iota_1(x)$, then every open neighbourhood of $\iota_2(r)$ contains $\iota_1(X)$, so $\iota_2(r) \in \overline{\{d\}} \subseteq \overline{D}$, contradicting $C \cap \overline{D} = \emptyset$. If $d = \iota_2(s)$, then either $r \le s$ (giving $\iota_2(r) \in \overline{\{d\}} \subseteq \overline{D}$, contradicting $C \cap \overline{D} = \emptyset$) or $s \le r$ (giving $d \in \overline{\{\iota_2(r)\}} \subseteq \overline{C}$, contradicting $\overline{C} \cap D = \emptyset$). Thus $C \subseteq \iota_1(X)$, and exchanging the roles of $C$ and $D$ gives $D \subseteq \iota_1(X)$.

Since $A$ is [metrizable](../bernstein-connected-set/metrizable.md) and [second countable](../bernstein-connected-set/second-countable.md), $A$ is Hausdorff (since [metrizable spaces are Hausdorff](../../theorems/metrizable-implies-t2.md)) and regular (since [metrizable spaces are regular](../../theorems/metrizable-implies-regular.md)). Therefore $X = C_u(A)$ is Hausdorff (by [the uniform-height cone preserves Hausdorffness](../../theorems/uniform-cone-t2.md)), regular (by [the uniform-height cone preserves regularity](../../theorems/uniform-cone-regular.md)), and second countable (by [the uniform-height cone preserves second countability](../../theorems/uniform-cone-second-countable.md)). Hence $X$ is metrizable (since [regular Hausdorff second countable spaces are metrizable](../../theorems/regular-t2-second-countable-implies-metrizable.md)), so $X$ is perfectly normal (since [metrizable spaces are perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md)) and completely normal (since [perfectly normal spaces are completely normal](../../theorems/perfectly-normal-implies-completely-normal.md)).

Because $\iota_1 : X \to Y$ is an open embedding, $C_0 = \iota_1^{-1}(C)$ and $D_0 = \iota_1^{-1}(D)$ are separated in $X$, so there exist disjoint open sets $U, V \subseteq X$ with $C_0 \subseteq U$ and $D_0 \subseteq V$. Then $\iota_1(U)$ and $\iota_1(V)$ are disjoint open sets in $Y$ containing $C$ and $D$ respectively. $\blacksquare$
