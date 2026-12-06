---
name: Indiscrete loop blow-ups and σ-compactness
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.sigma-compact, result.sigma-compact]
  - [~arg1.has-closed-point, ~result.sigma-compact, arg1.sigma-compact]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.sigmaCompactSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.sigmaCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.sigmaCompactSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md), the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) $\operatorname{Loop}(X)$ is [σ-compact](../properties/sigma-compact.md) if and only if $X$ is σ-compact.

## Proof

Let $W = X \vee S^1$ be the wedge sum identifying the canonical closed basepoint of $X$ with $1 \in S^1$, and let $r : \operatorname{Loop}(X) \to W$ be the retraction collapsing the blown-up indiscrete pair to $-1 \in S^1$. Because $\operatorname{Loop}(X)$ carries the topology induced by the surjection $r$, a subset $K \subseteq W$ is compact if and only if $r^{-1}(K)$ is compact in $\operatorname{Loop}(X)$ (open covers of $r^{-1}(K)$ are preimages of open covers of $K$), while the continuous image $r(M)$ of any compact set $M \subseteq \operatorname{Loop}(X)$ is compact in $W$. Hence countable compact coverings of $\operatorname{Loop}(X)$ and of $W$ transfer in both directions, so $\operatorname{Loop}(X)$ is σ-compact if and only if $W$ is σ-compact. Since $S^1$ is compact and therefore σ-compact, $W$ is σ-compact if and only if $X$ is σ-compact, by the equivalence for [closed-point wedges and σ-compactness](wedge-sigma-compact.md). $\blacksquare$
