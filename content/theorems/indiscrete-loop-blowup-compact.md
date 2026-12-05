---
name: Indiscrete loop blow-ups and compactness
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.compact, result.compact]
  - [~arg1.has-closed-point, ~result.compact, arg1.compact]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.compactSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.compactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.compactSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md), the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) $\operatorname{Loop}(X)$ is compact if and only if $X$ is compact.

## Proof

Let $W = X \vee S^1$ be the wedge sum identifying the canonical closed basepoint of $X$ with $1 \in S^1$, and let $r : \operatorname{Loop}(X) \to W$ be the retraction collapsing the blown-up indiscrete pair to $-1 \in S^1$. Because $\operatorname{Loop}(X)$ carries the topology induced by the surjection $r$, open covers of $\operatorname{Loop}(X)$ correspond bijectively to open covers of $W$ via $r^{-1}$, preserving finite subcovers. Hence $\operatorname{Loop}(X)$ is compact if and only if $W$ is compact. Since $S^1$ is compact, $W$ is compact if and only if $X$ is compact, by the equivalence for [closed-point wedges and compactness](wedge-compact.md). $\blacksquare$
