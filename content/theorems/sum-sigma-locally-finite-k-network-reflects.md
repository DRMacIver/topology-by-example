---
name: A summand of a sum with a $\sigma$-locally finite $k$-network has one
kind: transfer
operator: sum
clauses:
  - [~result.sigma-locally-finite-k-network, arg1.sigma-locally-finite-k-network]
  - [~result.sigma-locally-finite-k-network, arg2.sigma-locally-finite-k-network]
status: lean
lean: TopologyByExample.SatX2.sigmaLocallyFiniteKNetwork_left_of_sum
lean_proof: "⟨fun h ↦ @TopologyByExample.SatX2.sigmaLocallyFiniteKNetwork_left_of_sum X Y _ _ h, fun h ↦ @TopologyByExample.SatX2.sigmaLocallyFiniteKNetwork_right_of_sum X Y _ _ h⟩"
---
## Statement

If $X \sqcup Y$ has a [$\sigma$-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md), then so do $X$ and $Y$.

## Proof

Let $\mathcal{N} = \bigcup_n \mathcal{N}_n$ be a $k$-network of $X \sqcup Y$ with each $\mathcal{N}_n$ locally finite. For each $n$ let $\mathcal{N}_n'$ consist of the traces $N \cap X$ with $N \in \mathcal{N}_n$. A family of traces on a subspace of a locally finite family is locally finite in the subspace. If $K \subseteq U$ with $K$ compact in $X$ and $U$ open in $X$, then $K$ is compact in $X \sqcup Y$ and $U$ is open there, so finitely many members of $\mathcal{N}$ cover $K$ and lie inside $U$; their traces on $X$ cover $K$ and lie in $U$. Hence $\bigcup_n \mathcal{N}_n'$ is a $\sigma$-locally finite $k$-network of $X$. The argument for $Y$ is symmetric. $\blacksquare$
