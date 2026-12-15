---
name: Products of nonempty spaces reflect σ-locally finite k-networks
kind: transfer
operator: product
clauses:
  - [~result.sigma-locally-finite-k-network, arg1.sigma-locally-finite-k-network]
  - [~result.sigma-locally-finite-k-network, arg2.sigma-locally-finite-k-network]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.SatX1.sigmaLocallyFiniteKNetwork_of_prod_left
lean_proof: "⟨fun h ↦ @TopologyByExample.SatX1.sigmaLocallyFiniteKNetwork_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.SatX1.sigmaLocallyFiniteKNetwork_of_prod_right X Y _ _ _ h⟩"
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ has a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md), then so do $X$ and $Y$.

## Proof

Choose $y_0 \in Y$ and let $e : X \to X \times Y$, $e(x) = (x, y_0)$, an embedding. Let $\mathcal{N} = \bigcup_n \mathcal{N}_n$ be a $k$-network of $X \times Y$ with each $\mathcal{N}_n$ locally finite. The family of traces $e^{-1}(N)$, $N \in \mathcal{N}$, is the union of the families $e^{-1}(\mathcal{N}_n)$, each locally finite in $X$ because $e$ is continuous. It is a $k$-network of $X$: if $C \subseteq U$ with $C$ compact and $U$ open in $X$, then $U = e^{-1}(V)$ for an open $V$ of $X \times Y$ since $e$ is an embedding, and $e(C) \subseteq V$ is compact. So some finite subfamily of $\mathcal{N}$ has union between $e(C)$ and $V$, and the traces of its members have union between $C$ and $U$. The argument for $Y$ is the same. $\blacksquare$
