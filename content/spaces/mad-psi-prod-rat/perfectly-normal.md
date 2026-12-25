---
value: false
status: lean
lean: TopologyByExample.MADPsiProdRat.not_perfectlyNormalSpace
---
Suppose for contradiction that $\Psi \times \mathbb{Q}$ is perfectly normal. Then it is [completely normal](../../theorems/perfectly-normal-implies-completely-normal.md) and hence [normal](../../theorems/completely-normal-implies-normal.md). Since $\mathbb{Q}$ is nonempty and [normality passes from a product to its first factor](../../theorems/product-normal-first-factor.md), $\Psi$ would be normal. However, $\Psi$ is [separable](../mad-psi-space/separable.md) and its set $P = \{p_A : A \in \mathcal{A}\}$ of added points is closed (its complement $\mathbb{N}$ is a union of open singletons), discrete (each $p_A$ has the open neighbourhood $\{p_A\} \cup A$ meeting $P$ only at $p_A$), and of [cardinality $\mathfrak{c}$](../mad-psi-space/cardinality-c.md), contradicting that [a separable space with a closed discrete subset of cardinality $\mathfrak{c}$ is not normal](../../theorems/jones-lemma-implies-not-normal.md). $\blacksquare$
