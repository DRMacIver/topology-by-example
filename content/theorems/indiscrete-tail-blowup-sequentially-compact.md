---
name: Indiscrete tail blow-ups and sequential compactness
kind: transfer
operator: indiscrete-tail-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.sequentially-compact, result.sequentially-compact]
  - [~arg1.has-closed-point, ~result.sequentially-compact, arg1.sequentially-compact]
status: lean
lean: TopologyByExample.IndiscreteTailBlowUp.seqCompactSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.seqCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteTailBlowUp.seqCompactSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md), the [indiscrete tail blow-up](../operators/indiscrete-tail-blowup.md) $\operatorname{Tail}(X)$ is [sequentially compact](../properties/sequentially-compact.md) if and only if $X$ is sequentially compact.

## Proof

Let $W = X \vee I$ be the wedge sum identifying the canonical closed basepoint of $X$ with $1 \in I$, and let $r : \operatorname{Tail}(X) \to W$ be the retraction collapsing the blown-up indiscrete pair to $0 \in I$. Because $\operatorname{Tail}(X)$ carries the topology induced by the surjection $r$, a sequence $(z_n)$ in $\operatorname{Tail}(X)$ converges to $z$ if and only if $(r(z_n))$ converges to $r(z)$ in $W$. If $\operatorname{Tail}(X)$ is sequentially compact, any sequence $(w_n)$ in $W$ lifts to a sequence $(z_n)$ with $r(z_n) = w_n$, whose convergent subsequence projects to a convergent subsequence of $(w_n)$. Conversely, if $W$ is sequentially compact, any sequence $(z_n)$ in $\operatorname{Tail}(X)$ projects to $(r(z_n))$ in $W$, which has a subsequence converging to some $w \in W$; then that subsequence of $(z_n)$ converges to any point in $r^{-1}(w)$. Hence $\operatorname{Tail}(X)$ is sequentially compact if and only if $W$ is sequentially compact. Since $I$ is compact and metrizable and therefore sequentially compact, $W$ is sequentially compact if and only if $X$ is sequentially compact, by the equivalence for [closed-point wedges and sequential compactness](wedge-sequentially-compact.md). $\blacksquare$
