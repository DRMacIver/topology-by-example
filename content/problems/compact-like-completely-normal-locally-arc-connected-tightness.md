---
name: Countable tightness in locally compact or σ-compact completely normal locally arc-connected spaces
origin: here
literature_search: 'We checked results on locally connected and locally path-connected hereditarily normal compacta, long lines, and one-point compactifications, without finding a ZFC example of a locally compact or σ-compact Hausdorff completely normal locally arc-connected space of uncountable tightness or a theorem excluding one.'
status: open
properties: [sigma-compact, locally-compact, t2, completely-normal, locally-arc-connected, countable-tightness]
combinations:
  - [sigma-compact, t2, completely-normal, locally-arc-connected, ~countable-tightness]
  - [locally-compact, t2, completely-normal, locally-arc-connected, ~countable-tightness]
---
## Statement

Must every [Hausdorff](../properties/t2.md) [completely normal](../properties/completely-normal.md) [locally arc-connected](../properties/locally-arc-connected.md) space that is [$\sigma$-compact](../properties/sigma-compact.md) or [locally compact](../properties/locally-compact.md) have [countable tightness](../properties/countable-tightness.md)?

## What is known

When the space also satisfies the countable chain condition and is locally compact, the assumption $2^{\aleph_1} > \mathfrak{c}$ [forces countable tightness](../theorems/not-two-pow-aleph-one-eq-c-locally-compact-t2-ccc-completely-normal-implies-countably-tight.md). Thus any example satisfying the countable chain condition cannot be constructed in ZFC alone.

Each of the remaining hypotheses is essential for the obstruction. Dropping local arc-connectedness to arc-connectedness and local connectedness yields the [long circle](../spaces/long-circle/index.md), which is compact, Hausdorff, completely normal, and not countably tight. Weakening the failure of countable tightness to the failure of first countability yields the [compact uncountable star](../spaces/compact-uncountable-star/index.md), which is compact, Hausdorff, completely normal, locally arc-connected, and Fréchet–Urysohn. Dropping complete normality to compactness and Hausdorff separation yields the [fuzzy tower compactum](../spaces/fuzzy-tower-compactum/index.md), which is compact, Hausdorff, locally arc-connected, and not countably tight. Attaching arcs from every ordinal $\alpha < \omega_1$ to $\omega_1$ in order to witness uncountable tightness inside a locally compact completely normal space either introduces a Tychonoff-plank obstruction to complete normality or causes midpoints to accumulate at limit ordinals in a way that violates local compactness or Hausdorff separation.

## Combinations decided

This question decides whether either of the following combinations of properties is realised by a topological space in ZFC:

* [$\sigma$-compact](../properties/sigma-compact.md), [Hausdorff](../properties/t2.md), [completely normal](../properties/completely-normal.md), [locally arc-connected](../properties/locally-arc-connected.md), and [not countably tight](../properties/countable-tightness.md);
* [locally compact](../properties/locally-compact.md), [Hausdorff](../properties/t2.md), [completely normal](../properties/completely-normal.md), [locally arc-connected](../properties/locally-arc-connected.md), and [not countably tight](../properties/countable-tightness.md).
