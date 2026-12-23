---
name: 'Under $\mathsf{MA}(\sigma\text{-centred})$, T₁ spaces with fewer than $\mathfrak c$ points have only constant paths'
kind: implication
hypotheses: [t1, cardinality-less-than-c]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.SmallSpaces.totallyPathDisconnected
axioms: [martins-axiom-sigma-centred]
---
## Statement

Assume [Martin’s axiom for $\sigma$-centred posets](../axioms/martins-axiom-sigma-centred.md). Every [T₁](../properties/t1.md) space with
[fewer than $\mathfrak c$ points](../properties/cardinality-less-than-c.md) is [totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

Let $X$ be such a space and let $\gamma:[0,1]\to X$ be a path. Let $X'$ be the set $X$ with the [cofinite topology](../properties/has-cofinite-topology.md). The finite subsets of $X$ are closed, so the identity $X\to X'$ is continuous, and $\gamma$ is also a path in $X'$. Since [cofinite spaces with fewer than $\mathfrak c$ points have only constant paths](ma-sigma-centred-cofinite-less-than-c-implies-totally-path-disconnected.md), $\gamma$ is constant. $\blacksquare$
