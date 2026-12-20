---
name: Continuum, arc and dendrite
aliases: [continuum, subcontinuum, arc, dendrite, indecomposable continuum, hereditarily indecomposable]
topics: [connectedness, metric-and-polish]
summary: Compact connected Hausdorff spaces (continua), homeomorphs of $[0, 1]$ (arcs), locally connected metric continua containing no simple closed curve (dendrites), and indecomposable continua.
---
## Definition

- A **continuum** is a nonempty [compact](../properties/compact.md) [connected](../properties/connected.md) [Hausdorff](../properties/t2.md) space (often required to be metrizable in continuum theory; see the property [continuum](../properties/continuum-space.md)). A continuum is *nondegenerate* if it has more than one point. A **subcontinuum** is a subspace that is itself a continuum.
- An **arc** is a space homeomorphic to the closed unit interval $[0, 1]$. A space in which every two distinct points are joined by an embedded arc is [arc-connected](../properties/arc-connected.md).
- A **dendrite** is a [locally connected](../properties/locally-connected.md) metrizable continuum that contains no simple closed curve (no subspace homeomorphic to the [circle](../spaces/circle/index.md)).

## Decomposable and indecomposable continua

A nondegenerate continuum $X$ is *decomposable* if it can be written as $X = A \cup B$ for two proper subcontinua $A, B \subsetneq X$, and **indecomposable** otherwise. A continuum is **hereditarily indecomposable** if every nondegenerate subcontinuum of it is indecomposable.

Examples illustrating this spectrum include the [Ważewski universal dendrite](../spaces/wazewski-universal-dendrite/index.md), the [bucket-handle continuum](../spaces/bucket-handle/index.md) (an indecomposable planar continuum), and the [pseudo-arc](../spaces/pseudo-arc/index.md) (a hereditarily indecomposable, [homogeneous](../properties/homogeneous.md) metric continuum).
