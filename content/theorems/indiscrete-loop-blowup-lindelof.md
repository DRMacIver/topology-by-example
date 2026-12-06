---
name: Indiscrete loop blow-ups and the Lindelöf property
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.lindelof, result.lindelof]
  - [~arg1.has-closed-point, ~result.lindelof, arg1.lindelof]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.lindelofSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.lindelofSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.lindelofSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md), the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) $\operatorname{Loop}(X)$ is [Lindelöf](../properties/lindelof.md) if and only if $X$ is Lindelöf.

## Proof

Let $W = X \vee S^1$ be the wedge sum identifying the canonical closed basepoint of $X$ with $1 \in S^1$, and let $r : \operatorname{Loop}(X) \to W$ be the retraction collapsing the blown-up indiscrete pair to $-1 \in S^1$. Because $\operatorname{Loop}(X)$ carries the topology induced by the surjection $r$, the map $U \mapsto r^{-1}(U)$ gives a bijection between open covers of $W$ and open covers of $\operatorname{Loop}(X)$ preserving countable subcovers. Hence $\operatorname{Loop}(X)$ is Lindelöf if and only if $W$ is Lindelöf. Since $S^1$ is compact and therefore Lindelöf, $W$ is Lindelöf if and only if $X$ is Lindelöf, by the equivalence for [closed-point wedges and the Lindelöf property](wedge-lindelof.md). $\blacksquare$
