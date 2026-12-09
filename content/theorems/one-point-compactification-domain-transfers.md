---
name: Sobriety, coherence, KC, local compactness, and Baireness of one-point compactifications
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.t2, result.sober]
  - [~arg1.t2, result.well-filtered]
  - [~arg1.t2, result.coherent]
  - [~arg1.t2, ~arg1.first-countable, result.kc-space]
  - [~result.locally-compact, arg1.locally-compact]
  - [~result.baire, arg1.baire]
status: lean
lean: TopologyByExample.OnePoint.soberSpace_of_t2
lean_proof: "⟨fun h ↦ @TopologyByExample.OnePoint.soberSpace_of_t2 X _ h, fun h ↦ @TopologyByExample.OnePoint.wellFilteredSpace_of_t2 X _ h, fun h ↦ @TopologyByExample.OnePoint.coherentSpace_of_t2 X _ h, fun h₁ h₂ ↦ @TopologyByExample.OnePoint.kcSpace_of_t2_of_firstCountable X _ h₁ h₂, fun h ↦ @TopologyByExample.OnePoint.locallyCompactSpace_of_onePoint X _ h, fun h ↦ @TopologyByExample.OnePoint.baireSpace_of_onePoint X _ h⟩"
---
## Statement

For any space $X$, if $X^*$ is [locally compact](../properties/locally-compact.md) (respectively [Baire](../properties/baire.md)), then $X$ is locally compact (respectively Baire). If $X$ is [Hausdorff](../properties/t2.md), then $X^*$ is [sober](../properties/sober.md), [well-filtered](../properties/well-filtered.md), and [coherent](../properties/coherent.md); if $X$ is also [first countable](../properties/first-countable.md), then $X^*$ is [KC](../properties/kc-space.md).

## Proof

*Reflection of local compactness and Baireness.* Both properties pass to open subspaces, and $X$ embeds as an open subspace of $X^*$.

*Sobriety, well-filteredness, and coherence for Hausdorff $X$.* Every nonempty irreducible closed subset of $X^*$ that meets the open Hausdorff subspace $X$ meets it in a singleton, so its closure is that singleton; otherwise it is $\{\infty\}$. Hence $X^*$ is sober and therefore well-filtered. If $K_1, K_2 \subseteq X^*$ are compact, then $K_1 \cap K_2$ is either contained in $X$ (hence closed in $X$ and compact) or contains $\infty$, in which case any open cover contains a neighbourhood of $\infty$ missing only a compact closed subset of $X$, leaving a closed subset of a compact set.

*KC for first countable Hausdorff $X$.* If $K \subseteq X^*$ is compact and $x \in X \setminus K$, first countability at $x$ separates $x$ from $K \cap X$ or produces a convergent sequence in $K \cap X$ tending to $x$, contradicting compactness of $K$ in $X^*$. $\blacksquare$
