---
name: Indiscrete tail blow-ups and separability
kind: transfer
operator: indiscrete-tail-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.separable, result.separable]
  - [~arg1.has-closed-point, ~result.separable, arg1.separable]
status: lean
lean: TopologyByExample.IndiscreteTailBlowUp.separableSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.separableSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.separableSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md), the [indiscrete tail blow-up](../operators/indiscrete-tail-blowup.md) $\operatorname{Tail}(X)$ is [separable](../properties/separable.md) if and only if $X$ is separable.

## Proof

Let $W = X \vee I$ be the wedge sum identifying the canonical closed basepoint of $X$ with $1 \in I$, and let $r : \operatorname{Tail}(X) \to W$ be the retraction collapsing the blown-up indiscrete pair to $0 \in I$. Because $\operatorname{Tail}(X)$ carries the topology induced by the surjection $r$, the nonempty open sets of $\operatorname{Tail}(X)$ are precisely the preimages $r^{-1}(U)$ of nonempty open sets $U \subseteq W$. If $D \subseteq \operatorname{Tail}(X)$ is countable and dense, then $r(D)$ is countable and dense in $W$; conversely, if $E \subseteq W$ is countable and dense, choosing one preimage in $r^{-1}(w)$ for each $w \in E$ yields a countable subset of $\operatorname{Tail}(X)$ meeting every nonempty open set $r^{-1}(U)$. Hence $\operatorname{Tail}(X)$ is separable if and only if $W$ is separable. Since $I$ is separable, $W$ is separable if and only if $X$ is separable, by the equivalence for [closed-point wedges and separability](wedge-separable.md). $\blacksquare$
