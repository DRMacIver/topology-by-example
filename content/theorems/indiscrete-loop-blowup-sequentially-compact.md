---
name: Indiscrete loop blow-ups and sequential compactness
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.sequentially-compact, result.sequentially-compact]
  - [~arg1.has-closed-point, ~result.sequentially-compact, arg1.sequentially-compact]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.seqCompactSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.seqCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.seqCompactSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md), the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) $\operatorname{Loop}(X)$ is [sequentially compact](../properties/sequentially-compact.md) if and only if $X$ is sequentially compact.

## Proof

Let $W = X \vee S^1$ be the wedge sum identifying the canonical closed basepoint of $X$ with $1 \in S^1$, and let $r : \operatorname{Loop}(X) \to W$ be the retraction collapsing the blown-up indiscrete pair to $-1 \in S^1$. Because $\operatorname{Loop}(X)$ carries the topology induced by the surjection $r$, a sequence $(z_n)$ in $\operatorname{Loop}(X)$ converges to $z$ if and only if $(r(z_n))$ converges to $r(z)$ in $W$. If $\operatorname{Loop}(X)$ is sequentially compact, any sequence $(w_n)$ in $W$ lifts to a sequence $(z_n)$ with $r(z_n) = w_n$, whose convergent subsequence projects to a convergent subsequence of $(w_n)$. Conversely, if $W$ is sequentially compact, any sequence $(z_n)$ in $\operatorname{Loop}(X)$ projects to $(r(z_n))$ in $W$, which has a subsequence converging to some $w \in W$; then that subsequence of $(z_n)$ converges to any point in $r^{-1}(w)$. Hence $\operatorname{Loop}(X)$ is sequentially compact if and only if $W$ is sequentially compact. Since $S^1$ is compact and metrizable and therefore sequentially compact, $W$ is sequentially compact if and only if $X$ is sequentially compact, by the equivalence for [closed-point wedges and sequential compactness](wedge-sequentially-compact.md). $\blacksquare$
