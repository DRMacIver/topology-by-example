---
name: Indiscrete loop blow-ups and separability
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.separable, result.separable]
  - [~arg1.has-closed-point, ~result.separable, arg1.separable]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.separableSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.separableSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.separableSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md), the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) $\operatorname{Loop}(X)$ is [separable](../properties/separable.md) if and only if $X$ is separable.

## Proof

Let $W = X \vee S^1$ be the wedge sum identifying the canonical closed basepoint of $X$ with $1 \in S^1$, and let $r : \operatorname{Loop}(X) \to W$ be the retraction collapsing the blown-up indiscrete pair to $-1 \in S^1$. Because $\operatorname{Loop}(X)$ carries the topology induced by the surjection $r$, the nonempty open sets of $\operatorname{Loop}(X)$ are precisely the preimages $r^{-1}(U)$ of nonempty open sets $U \subseteq W$. If $D \subseteq \operatorname{Loop}(X)$ is countable and dense, then $r(D)$ is countable and dense in $W$; conversely, if $E \subseteq W$ is countable and dense, choosing one preimage in $r^{-1}(w)$ for each $w \in E$ yields a countable subset of $\operatorname{Loop}(X)$ meeting every nonempty open set $r^{-1}(U)$. Hence $\operatorname{Loop}(X)$ is separable if and only if $W$ is separable. Since $S^1$ is separable, $W$ is separable if and only if $X$ is separable, by the equivalence for [closed-point wedges and separability](wedge-separable.md). $\blacksquare$
