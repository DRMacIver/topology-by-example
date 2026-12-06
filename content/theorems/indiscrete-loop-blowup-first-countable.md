---
name: Indiscrete loop blow-ups and first countability
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.first-countable, result.first-countable]
  - [~arg1.has-closed-point, ~result.first-countable, arg1.first-countable]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.firstCountableTopology_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.firstCountableTopology_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.firstCountableTopology_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md), the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) $\operatorname{Loop}(X)$ is [first countable](../properties/first-countable.md) if and only if $X$ is first countable.

## Proof

Let $W = X \vee S^1$ be the wedge sum identifying the canonical closed basepoint of $X$ with $1 \in S^1$, and let $r : \operatorname{Loop}(X) \to W$ be the retraction collapsing the blown-up indiscrete pair to $-1 \in S^1$. Because $\operatorname{Loop}(X)$ carries the topology induced by the surjection $r$, the open neighbourhoods of any point $z \in \operatorname{Loop}(X)$ are precisely the preimages $r^{-1}(U)$ of open neighbourhoods $U$ of $r(z)$ in $W$. Hence $z$ has a countable neighbourhood base in $\operatorname{Loop}(X)$ if and only if $r(z)$ has a countable neighbourhood base in $W$, so $\operatorname{Loop}(X)$ is first countable if and only if $W$ is first countable. Since $S^1$ is metrizable and therefore first countable, $W$ is first countable if and only if $X$ is first countable, by the equivalence for [closed-point wedges and first countability](wedge-first-countable.md). $\blacksquare$
