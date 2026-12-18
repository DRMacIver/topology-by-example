---
name: A disjoint sum is hemicompact iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: hemicompact
status: lean
lean: TopologyByExample.SumExtendedTransfers.hemicompact_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [hemicompact](../properties/hemicompact.md) if and only if both $X$ and $Y$ are.

## Proof

*If $X$ and $Y$ are hemicompact.* Let $(K_i)_{i \in \mathbb{N}}$ and $(L_j)_{j \in \mathbb{N}}$ be countable cofinal families of compact subsets of $X$ and $Y$. The countable family $\{K_i \cup L_j : i, j \in \mathbb{N}\}$ consists of compact subsets of $X \sqcup Y$, and any compact $A \subseteq X \sqcup Y$ has compact traces $A \cap X \subseteq K_i$ and $A \cap Y \subseteq L_j$, hence $A \subseteq K_i \cup L_j$.

*If $X \sqcup Y$ is hemicompact.* If $(K_n)_{n \in \mathbb{N}}$ is cofinal among compact subsets of $X \sqcup Y$, then $(K_n \cap X)_{n \in \mathbb{N}}$ is a countable family of compact subsets of $X$ that dominates every compact subset of $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
