---
name: A disjoint sum has a countable k-network iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: countable-k-network
status: lean
lean: TopologyByExample.SumExtendedTransfers.countableKNetwork_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ has a [countable $k$-network](../properties/countable-k-network.md) if and only if both $X$ and $Y$ do.

## Proof

*If $X$ and $Y$ have countable $k$-networks.* Let $\mathcal{N}_X$ and $\mathcal{N}_Y$ be countable $k$-networks for $X$ and $Y$. Given a compact subset $K \subseteq X \sqcup Y$ inside an open set $U$, the traces $K \cap X$ and $K \cap Y$ are compact in $X$ and $Y$, so finite subfamilies of $\mathcal{N}_X$ and $\mathcal{N}_Y$ cover $K \cap X$ inside $U \cap X$ and $K \cap Y$ inside $U \cap Y$. Their union is a finite subfamily of the countable family $\mathcal{N}_X \cup \mathcal{N}_Y$ covering $K$ inside $U$.

*If $X \sqcup Y$ has a countable $k$-network.* Let $\mathcal{N}$ be a countable $k$-network for $X \sqcup Y$. For any compact $K \subseteq X$ and open $U \subseteq X$ with $K \subseteq U$, both $K$ and $U$ are compact and open in $X \sqcup Y$, so a finite subfamily of $\mathcal{N}$ covers $K$ inside $U$. Taking traces on $X$ shows that $\{N \cap X : N \in \mathcal{N}\}$ is a countable $k$-network for $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
