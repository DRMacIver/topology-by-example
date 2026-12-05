---
name: Indiscrete tail blow-ups and compactness
kind: transfer
operator: indiscrete-tail-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.compact, result.compact]
  - [~arg1.has-closed-point, ~result.compact, arg1.compact]
status: lean
lean: TopologyByExample.IndiscreteTailBlowUp.compactSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.compactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.compactSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md), the [indiscrete tail blow-up](../operators/indiscrete-tail-blowup.md) $\operatorname{Tail}(X)$ is compact if and only if $X$ is compact.

## Proof

Let $W = X \vee I$ be the wedge sum identifying the canonical closed basepoint of $X$ with $1 \in I$, and let $r : \operatorname{Tail}(X) \to W$ be the retraction collapsing the blown-up indiscrete pair to $0 \in I$. Because $\operatorname{Tail}(X)$ carries the topology induced by the surjection $r$, the open sets of $\operatorname{Tail}(X)$ are precisely the preimages $r^{-1}(U)$ of open sets $U \subseteq W$, so a family of open sets covers $\operatorname{Tail}(X)$ if and only if its images under $r$ cover $W$, and the same holds for finite subfamilies. Hence $\operatorname{Tail}(X)$ is compact if and only if $W$ is compact. Since $I$ is compact, $W$ is compact if and only if $X$ is compact, by the equivalence for [closed-point wedges and compactness](wedge-compact.md). $\blacksquare$
