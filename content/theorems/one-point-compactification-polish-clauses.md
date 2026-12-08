---
name: Polish properties of one-point compactifications
kind: transfer
operator: one-point-compactification
clauses:
- - ~result.nowhere-locally-compact
- - ~arg1.has-countable-dispersion-set
  - result.has-countable-dispersion-set
- - ~arg1.countable-dimensional
  - result.countable-dimensional
- - ~arg1.discrete
  - ~arg1.countable
  - result.embeddable-in-real-line
status: lean
lean: TopologyByExample.PolishSpaces.onePoint_not_nowhereLocallyCompact
lean_proof: ⟨TopologyByExample.PolishSpaces.onePoint_not_nowhereLocallyCompact, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.onePoint_hasCountableDispersionSet, fun h ↦ by let := h; exact TopologyByExample.PolishSpaces.onePoint_countableDimensional, fun h1 h2 ↦ by let := h1; let := h2; exact TopologyByExample.PolishSpaces.onePoint_embeddableInRealLine_of_discrete_countable⟩
---
## Statement

Every [one-point compactification](../operators/one-point-compactification.md) $X^*$ is not [nowhere locally compact](../properties/nowhere-locally-compact.md), preserves having a [countable dispersion set](../properties/has-countable-dispersion-set.md) and [countable-dimensionality](../properties/countable-dimensional.md), and embeds in $\mathbb{R}$ whenever $X$ is [countable](../properties/countable.md) and [discrete](../properties/discrete.md).

## Proof

Since $X^*$ is compact and nonempty, the whole space is a compact neighbourhood of every point. Adjoining the single point $\infty$ preserves both countable dispersion sets and countable covers by zero-dimensional subspaces. For countable discrete $X$, mapping the points to $\{1/(n+1)\}$ and $\infty$ to $0$ embeds $X^*$ into $\mathbb{R}$. $\blacksquare$
