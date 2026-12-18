---
name: A disjoint sum has a σ-locally finite k-network iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: sigma-locally-finite-k-network
status: lean
lean: TopologyByExample.SumExtendedTransfers.sigmaLocallyFiniteKNetwork_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ has a [$\sigma$-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md) if and only if both $X$ and $Y$ do.

## Proof

*If $X$ and $Y$ have $\sigma$-locally finite $k$-networks.* Write the $k$-networks as $\bigcup_n \mathcal{B}_n$ in $X$ and $\bigcup_n \mathcal{C}_n$ in $Y$ with each stage locally finite. Each $\mathcal{B}_n \cup \mathcal{C}_n$ is locally finite in $X \sqcup Y$, and since every compact subset of $X \sqcup Y$ splits into compact traces in $X$ and $Y$, the union $\bigcup_n (\mathcal{B}_n \cup \mathcal{C}_n)$ is a $k$-network for $X \sqcup Y$.

*If $X \sqcup Y$ has a $\sigma$-locally finite $k$-network.* Taking traces on $X$ preserves both local finiteness at each stage and the $k$-network property for compact subsets of $X$, giving a $\sigma$-locally finite $k$-network for $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
