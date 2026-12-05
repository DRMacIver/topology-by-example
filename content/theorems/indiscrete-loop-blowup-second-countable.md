---
name: Indiscrete loop blow-ups and second countability
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.second-countable, result.second-countable]
  - [~arg1.has-closed-point, ~result.second-countable, arg1.second-countable]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.secondCountableTopology_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.secondCountableTopology_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.secondCountableTopology_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md), the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) $\operatorname{Loop}(X)$ is [second countable](../properties/second-countable.md) if and only if $X$ is second countable.

## Proof

Let $W = X \vee S^1$ be the wedge sum identifying the canonical closed basepoint of $X$ with $1 \in S^1$, and let $r : \operatorname{Loop}(X) \to W$ be the retraction collapsing the blown-up indiscrete pair to $-1 \in S^1$. Because $\operatorname{Loop}(X)$ carries the topology induced by the surjection $r$, the map $U \mapsto r^{-1}(U)$ is an order-preserving bijection between the open sets of $W$ and those of $\operatorname{Loop}(X)$ that preserves arbitrary unions. Thus a family of open sets is a base for $W$ if and only if its preimages form a base for $\operatorname{Loop}(X)$, so $\operatorname{Loop}(X)$ is second countable if and only if $W$ is second countable. Since $S^1$ is second countable, $W$ is second countable if and only if $X$ is second countable, by the equivalence for [closed-point wedges and second countability](wedge-second-countable.md). $\blacksquare$
