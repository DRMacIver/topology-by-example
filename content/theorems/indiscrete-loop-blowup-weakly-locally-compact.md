---
name: Indiscrete loop blow-ups and weak local compactness
kind: transfer
operator: indiscrete-loop-blowup
clauses:
  - [~arg1.has-closed-point, ~arg1.weakly-locally-compact, result.weakly-locally-compact]
  - [~arg1.has-closed-point, ~result.weakly-locally-compact, arg1.weakly-locally-compact]
status: lean
lean: TopologyByExample.IndiscreteLoopBlowUp.weaklyLocallyCompactSpace_iff
lean_proof: "⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.weaklyLocallyCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.weaklyLocallyCompactSpace_iff.mp h⟩"
---
## Statement

For a space $X$ that [has a closed point](../properties/has-closed-point.md), the [indiscrete loop blow-up](../operators/indiscrete-loop-blowup.md) $\operatorname{Loop}(X)$ is [weakly locally compact](../properties/weakly-locally-compact.md) if and only if $X$ is weakly locally compact.

## Proof

Let $W = X \vee S^1$ be the wedge sum identifying the canonical closed basepoint of $X$ with $1 \in S^1$, and let $r : \operatorname{Loop}(X) \to W$ be the retraction collapsing the blown-up indiscrete pair to $-1 \in S^1$. Because $\operatorname{Loop}(X)$ carries the topology induced by the surjection $r$, the map $r$ is continuous and open, and for every compact set $K \subseteq W$ its preimage $r^{-1}(K)$ is compact in $\operatorname{Loop}(X)$ (every open cover of $r^{-1}(K)$ consists of preimages of open sets covering $K$). If $W$ is weakly locally compact and $z \in \operatorname{Loop}(X)$, a compact neighbourhood $K$ of $r(z)$ pulls back to a compact neighbourhood $r^{-1}(K)$ of $z$. Conversely, if $\operatorname{Loop}(X)$ is weakly locally compact and $w \in W$, choose $z \in r^{-1}(w)$ and a compact neighbourhood $M$ of $z$; then $r(M)$ is a compact neighbourhood of $w$ because $r$ is continuous and open. Hence $\operatorname{Loop}(X)$ is weakly locally compact if and only if $W$ is weakly locally compact. Since $S^1$ is compact and therefore weakly locally compact, $W$ is weakly locally compact if and only if $X$ is weakly locally compact, by the equivalence for [closed-point wedges and weak local compactness](wedge-weakly-locally-compact.md). $\blacksquare$
