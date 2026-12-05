---
name: Indiscrete tail blow-ups and paracompactness
kind: transfer
operator: indiscrete-tail-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.paracompact, result.paracompact]
  - [~arg1.has-closed-point, ~result.paracompact, arg1.paracompact]
status: lean
lean: TopologyByExample.IndiscreteTailBlowUp.paracompactSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.paracompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.paracompactSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md), the [indiscrete tail blow-up](../operators/indiscrete-tail-blowup.md) $\operatorname{Tail}(X)$ is [paracompact](../properties/paracompact.md) if and only if $X$ is paracompact.

## Proof

Let $W = X \vee I$ be the wedge sum identifying the canonical closed basepoint of $X$ with $1 \in I$, and let $r : \operatorname{Tail}(X) \to W$ be the retraction collapsing the blown-up indiscrete pair to $0 \in I$. Because $\operatorname{Tail}(X)$ carries the topology induced by the surjection $r$, the map $U \mapsto r^{-1}(U)$ is an order-preserving bijection between the open sets of $W$ and those of $\operatorname{Tail}(X)$ that preserves covers, refinements, and nonempty intersections. Consequently, a family of open sets in $W$ is locally finite if and only if the family of its preimages is locally finite in $\operatorname{Tail}(X)$, so $\operatorname{Tail}(X)$ is paracompact if and only if $W$ is paracompact. Since $I$ is compact and therefore paracompact, $W$ is paracompact if and only if $X$ is paracompact, by the equivalence for [closed-point wedges and paracompactness](wedge-paracompact.md). $\blacksquare$
