---
name: Indiscrete tail blow-ups and first countability
kind: transfer
operator: indiscrete-tail-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.first-countable, result.first-countable]
  - [~arg1.has-closed-point, ~result.first-countable, arg1.first-countable]
status: lean
lean: TopologyByExample.IndiscreteTailBlowUp.firstCountableTopology_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.firstCountableTopology_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.firstCountableTopology_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md), the [indiscrete tail blow-up](../operators/indiscrete-tail-blowup.md) $\operatorname{Tail}(X)$ is [first countable](../properties/first-countable.md) if and only if $X$ is first countable.

## Proof

Let $W = X \vee I$ be the wedge sum identifying the canonical closed basepoint of $X$ with $1 \in I$, and let $r : \operatorname{Tail}(X) \to W$ be the retraction collapsing the blown-up indiscrete pair to $0 \in I$. Because $\operatorname{Tail}(X)$ carries the topology induced by the surjection $r$, the open neighbourhoods of any point $z \in \operatorname{Tail}(X)$ are precisely the preimages $r^{-1}(U)$ of open neighbourhoods $U$ of $r(z)$ in $W$. Hence $z$ has a countable neighbourhood base in $\operatorname{Tail}(X)$ if and only if $r(z)$ has a countable neighbourhood base in $W$, so $\operatorname{Tail}(X)$ is first countable if and only if $W$ is first countable. Since $I$ is metrizable and therefore first countable, $W$ is first countable if and only if $X$ is first countable, by the equivalence for [closed-point wedges and first countability](wedge-first-countable.md). $\blacksquare$
