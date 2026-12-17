---
name: Local arc-connectedness in locally compact completely normal Fréchet–Urysohn arc-connected locally connected spaces
origin: here
literature_search: 'We checked results on locally connected hereditarily normal continua and the first-countable version of this question, without finding a ZFC example of a locally compact Hausdorff completely normal Fréchet–Urysohn arc-connected locally connected space that is not locally arc-connected or a theorem ruling one out.'
status: open
axioms: [martins-axiom-aleph-one]
properties: [locally-compact, t2, completely-normal, arc-connected, locally-connected, locally-arc-connected, frechet-urysohn]
combinations:
  - [locally-compact, t2, completely-normal, arc-connected, locally-connected, ~locally-arc-connected, frechet-urysohn]
---
## Statement

Must every [locally compact](../properties/locally-compact.md) [Hausdorff](../properties/t2.md) [completely normal](../properties/completely-normal.md) [Fréchet–Urysohn](../properties/frechet-urysohn.md) [arc-connected](../properties/arc-connected.md) [locally connected](../properties/locally-connected.md) space be [locally arc-connected](../properties/locally-arc-connected.md)?

## What is known

Under [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md), every locally compact Hausdorff countably tight space with the countable chain condition is [separable](../theorems/ma-aleph-one-locally-compact-t2-ccc-countably-tight-implies-separable.md); any ccc example would therefore also fail to be ruled out only by non-ccc constructions.

Dropping the Fréchet–Urysohn hypothesis yields the [long circle](../spaces/long-circle/index.md), which is compact, Hausdorff, completely normal, arc-connected, and locally connected, yet not locally arc-connected at its point at infinity. Dropping complete normality allows cone constructions over non-metrizable locally connected continua, while dropping arc-connectedness yields the [lexicographic Hilbert cube wedge with $\mathfrak{c}$ arms](../spaces/lex-cube-wedge-continuum/index.md), which is compact, Hausdorff, completely normal, Fréchet–Urysohn, locally connected, and totally path disconnected. By contrast, one-point compactifications of disjoint unions of metrizable locally connected pieces remain locally arc-connected at infinity, and taking a cone over a non-perfectly-normal space destroys complete normality by Katětov’s theorem. This is the Fréchet–Urysohn sibling of the first-countable local path-connectedness problem for locally compact completely normal spaces.

## Combinations decided

This question decides whether the following combination of properties is realised by a topological space in ZFC:

* [locally compact](../properties/locally-compact.md), [Hausdorff](../properties/t2.md), [completely normal](../properties/completely-normal.md), [Fréchet–Urysohn](../properties/frechet-urysohn.md), [arc-connected](../properties/arc-connected.md), [locally connected](../properties/locally-connected.md), and [not locally arc-connected](../properties/locally-arc-connected.md).
