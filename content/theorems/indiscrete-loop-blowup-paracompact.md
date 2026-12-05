---
name: Indiscrete loop blow-ups and paracompactness
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.paracompact, result.paracompact]
  - [~arg1.has-closed-point, ~result.paracompact, arg1.paracompact]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.paracompactSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.paracompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.paracompactSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md), the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) $\operatorname{Loop}(X)$ is [paracompact](../properties/paracompact.md) if and only if $X$ is paracompact.

## Proof

Let $W = X \vee S^1$ be the wedge sum identifying the canonical closed basepoint of $X$ with $1 \in S^1$, and let $r : \operatorname{Loop}(X) \to W$ be the retraction collapsing the blown-up indiscrete pair to $-1 \in S^1$. Because $\operatorname{Loop}(X)$ carries the topology induced by the surjection $r$, the map $U \mapsto r^{-1}(U)$ is an order-preserving bijection between the open sets of $W$ and those of $\operatorname{Loop}(X)$ that preserves covers, refinements, and local finiteness. Hence $\operatorname{Loop}(X)$ is paracompact if and only if $W$ is paracompact. Since $S^1$ is compact and therefore paracompact, $W$ is paracompact if and only if $X$ is paracompact, by the equivalence for [closed-point wedges and paracompactness](wedge-paracompact.md). $\blacksquare$
