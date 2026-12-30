---
name: 'Fréchet selection in locally compact hereditarily paracompact well-filtered coherent countable-dimensional spaces'
kind: implication
hypotheses: [locally-compact, coherent, well-filtered, countable-dimensional, hereditarily-paracompact]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.selection_of_coherent
lean_proof: >-
  (@TopologyByExample.Alpha.selection_of_coherent X t h1 h2 h3 (.inr (.inl h4)) (.inr (.inl h5))).2
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
[coherent](../properties/coherent.md)
[well-filtered](../properties/well-filtered.md)
[countable-dimensional](../properties/countable-dimensional.md)
space is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

The [zero-dimensional layers](generic-points-countable-layers.md) make
the generic points a relative $G_\delta$ in every singleton closure. The
[coherent limit argument](compact-ultrafilter-limits-coherent.md)
therefore supplies decreasing compact members of each converging
ultrafilter controlling its limits.

Hereditary paracompactness supplies a point-finite refinement on
the non-limit points and makes each closed separable subspace
hereditarily Lindelöf.
The [compact limit selection theorem](compact-ultrafilter-limits-selection.md)
now gives the Fréchet–Urysohn property. $\blacksquare$
