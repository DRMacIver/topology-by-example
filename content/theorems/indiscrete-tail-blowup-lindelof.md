---
name: Indiscrete tail blow-ups and the Lindelöf property
kind: transfer
operator: indiscrete-tail-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.lindelof, result.lindelof]
  - [~arg1.has-closed-point, ~result.lindelof, arg1.lindelof]
status: lean
lean: TopologyByExample.IndiscreteTailBlowUp.lindelofSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.lindelofSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.lindelofSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md), the [indiscrete tail blow-up](../operators/indiscrete-tail-blowup.md) $\operatorname{Tail}(X)$ is [Lindelöf](../properties/lindelof.md) if and only if $X$ is Lindelöf.

## Proof

Let $W = X \vee I$ be the wedge sum identifying the canonical closed basepoint of $X$ with $1 \in I$, and let $r : \operatorname{Tail}(X) \to W$ be the retraction collapsing the blown-up indiscrete pair to $0 \in I$. Because $\operatorname{Tail}(X)$ carries the topology induced by the surjection $r$, the map $U \mapsto r^{-1}(U)$ gives a bijection between open covers of $W$ and open covers of $\operatorname{Tail}(X)$ preserving countable subcovers. Hence $\operatorname{Tail}(X)$ is Lindelöf if and only if $W$ is Lindelöf. Since $I$ is compact and therefore Lindelöf, $W$ is Lindelöf if and only if $X$ is Lindelöf, by the equivalence for [closed-point wedges and the Lindelöf property](wedge-lindelof.md). $\blacksquare$
