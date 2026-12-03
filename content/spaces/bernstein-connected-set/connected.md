---
value: true
status: lean
lean: instance
---
The space $A$ is nonempty (since $a_0 \in A$). Suppose for contradiction that $A$ is the union of two disjoint nonempty sets open in $A$, say $A \cap U$ and $A \cap V$ for open sets $U, V \subseteq \mathbb{R}^2$. Then $U$ and $V$ are nonempty, and $A \cap (U \cap V) = \emptyset$; because $A$ is [dense in $\mathbb{R}^2$](results/density.md) and $U \cap V$ is open, it follows that $U \cap V = \emptyset$.

By the theorem on [a continuum outside two disjoint plane opens](../../theorems/plane-open-separation-continuum.md), there is a nondegenerate compact connected subset $K \subseteq \mathbb{R}^2 \setminus (U \cup V)$. Being compact in $\mathbb{R}^2$, $K$ is closed in $\mathbb{R}^2$, so it [meets $A$](results/meets-continua.md), contradicting $A \subseteq U \cup V$. Thus $A$ is connected. $\blacksquare$
