---
name: Indiscrete tail blow-ups and σ-compactness
kind: transfer
operator: indiscrete-tail-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.sigma-compact, result.sigma-compact]
  - [~arg1.has-closed-point, ~result.sigma-compact, arg1.sigma-compact]
status: lean
lean: TopologyByExample.IndiscreteTailBlowUp.sigmaCompactSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.sigmaCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.sigmaCompactSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md), the [indiscrete tail blow-up](../operators/indiscrete-tail-blowup.md) $\operatorname{Tail}(X)$ is [σ-compact](../properties/sigma-compact.md) if and only if $X$ is σ-compact.

## Proof

Let $W = X \vee I$ be the wedge sum identifying the canonical closed basepoint of $X$ with $1 \in I$, and let $r : \operatorname{Tail}(X) \to W$ be the retraction collapsing the blown-up indiscrete pair to $0 \in I$. Because $\operatorname{Tail}(X)$ carries the topology induced by the surjection $r$, a subset $K \subseteq W$ is compact if and only if $r^{-1}(K)$ is compact in $\operatorname{Tail}(X)$ (open covers of $r^{-1}(K)$ are preimages of open covers of $K$), while the continuous image $r(M)$ of any compact set $M \subseteq \operatorname{Tail}(X)$ is compact in $W$. Hence countable compact coverings of $\operatorname{Tail}(X)$ and of $W$ transfer in both directions, so $\operatorname{Tail}(X)$ is σ-compact if and only if $W$ is σ-compact. Since $I$ is compact and therefore σ-compact, $W$ is σ-compact if and only if $X$ is σ-compact, by the equivalence for [closed-point wedges and σ-compactness](wedge-sigma-compact.md). $\blacksquare$
