---
name: Hereditarily paracompact normal T₁ spaces with the countable chain condition are perfectly normal
kind: implication
hypotheses:
- hereditarily-paracompact
- countable-chain-condition
- normal
- t1
conclusion: perfectly-normal
status: lean
lean: TopologyByExample.CompactHausdorff.hereditarilyParacompact_ccc_normal_t1_perfectlyNormal
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md) [normal](../properties/normal.md) [$T_1$](../properties/t1.md) space satisfying the [countable chain condition](../properties/countable-chain-condition.md) is [perfectly normal](../properties/perfectly-normal.md).

## Proof

Every open subspace $U \subseteq X$ inherits the countable chain condition (any pairwise disjoint family of nonempty open subsets of $U$ is also a pairwise disjoint family of nonempty open subsets of $X$) and is paracompact by hereditary paracompactness. Because every paracompact space satisfying the countable chain condition is Lindelöf, every open subspace $U \subseteq X$ is Lindelöf.

Since $X$ is normal and $T_1$, it is regular. For each point $x \in U$, regularity provides an open neighbourhood $W_x$ of $x$ with $\overline{W_x} \subseteq U$. Extracting a countable subcover $\{W_{x_n} : n \in \mathbb{N}\}$ from the open cover $\{W_x : x \in U\}$ of the Lindelöf subspace $U$ expresses $U = \bigcup_{n=0}^\infty \overline{W_{x_n}}$ as a countable union of closed subsets of $X$. Therefore every closed subset of $X$ is a $G_\delta$ set, so $X$ is perfectly normal. $\blacksquare$
