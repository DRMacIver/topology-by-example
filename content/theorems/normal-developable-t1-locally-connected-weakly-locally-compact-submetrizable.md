---
name: Submetrizability of locally connected normal developable T₁ spaces with compact neighbourhoods
kind: implication
hypotheses: [normal, t1, developable, locally-connected, weakly-locally-compact]
conclusion: submetrizable
status: lean
lean: TopologyByExample.ChartDiagonal.local_submetrizable
references:
  - {source: handbook-set-theoretic-topology, locator: "ch. 14, Theorem 2.21, p. 642", note: "Reed and Zenor: locally compact, locally connected normal Moore spaces are metrizable"}
---
## Statement

A [normal](../properties/normal.md) [T₁](../properties/t1.md)
[developable](../properties/developable.md) space that is
[locally connected](../properties/locally-connected.md) and
[weakly locally compact](../properties/weakly-locally-compact.md)
is [submetrizable](../properties/submetrizable.md).

## Proof

Each connected component is closed, and local connectedness makes
it open. It inherits normality, compact neighbourhoods and a
development by restriction. It is Hausdorff by normality and T₁,
and [first countable](developable-implies-first-countable.md).
Thus each component
[has size at most the continuum](connected-first-countable-weakly-locally-compact-t2-cardinality.md)
and [admits a continuous injection into a countable power of the line](normal-developable-t1-cardinality-at-most-c-implies-submetrizable.md).

Choose one such injection on each component. They fit together to a
continuous map on the whole space since the components are open.
Adjoin the component index as a discrete coordinate. The resulting
map is a continuous injection into a metrizable space. $\blacksquare$
