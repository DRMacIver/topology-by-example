---
name: A disjoint sum has a σ-locally finite network iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: sigma-locally-finite-network
status: lean
lean: TopologyByExample.SumExtendedTransfers.sigmaLocallyFiniteNetwork_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ has a [$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md) if and only if both $X$ and $Y$ do.

## Proof

*If $X$ and $Y$ have $\sigma$-locally finite networks.* Write the networks as $\bigcup_n \mathcal{B}_n$ in $X$ and $\bigcup_n \mathcal{C}_n$ in $Y$ with each $\mathcal{B}_n$ and $\mathcal{C}_n$ locally finite. Because $X$ and $Y$ are open and disjoint in $X \sqcup Y$, each $\mathcal{B}_n \cup \mathcal{C}_n$ is locally finite in $X \sqcup Y$, and their union is a network for $X \sqcup Y$.

*If $X \sqcup Y$ has a $\sigma$-locally finite network.* Writing the network as $\bigcup_n \mathcal{B}_n$ with each $\mathcal{B}_n$ locally finite in $X \sqcup Y$, intersecting each $\mathcal{B}_n$ with $X$ yields a locally finite family in $X$ whose union over $n$ is a network for $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
