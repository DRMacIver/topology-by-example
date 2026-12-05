---
name: Indiscrete loop blow-ups and countable compactness
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.countably-compact, result.countably-compact]
  - [~arg1.has-closed-point, ~result.countably-compact, arg1.countably-compact]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.countablyCompactSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.countablyCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.countablyCompactSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md), the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) $\operatorname{Loop}(X)$ is [countably compact](../properties/countably-compact.md) if and only if $X$ is countably compact.

## Proof

Let $W = X \vee S^1$ be the wedge sum identifying the canonical closed basepoint of $X$ with $1 \in S^1$, and let $r : \operatorname{Loop}(X) \to W$ be the retraction collapsing the blown-up indiscrete pair to $-1 \in S^1$. Because $\operatorname{Loop}(X)$ carries the topology induced by the surjection $r$, the map $U \mapsto r^{-1}(U)$ gives a bijection between countable open covers of $W$ and countable open covers of $\operatorname{Loop}(X)$ preserving finite subcovers. Hence $\operatorname{Loop}(X)$ is countably compact if and only if $W$ is countably compact. Since $S^1$ is compact and therefore countably compact, $W$ is countably compact if and only if $X$ is countably compact, by the equivalence for [closed-point wedges and countable compactness](wedge-countably-compact.md). $\blacksquare$
