---
name: 'Locally compact, well-filtered, hereditarily paracompact countable-dimensional spaces are Fréchet–Urysohn'
kind: implication
hypotheses: [locally-compact, well-filtered, hereditarily-paracompact, countable-dimensional]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.CapturesLimits.selection_paracompact
lean_proof: >-
  (@TopologyByExample.Alpha.CapturesLimits.selection_paracompact X t h1 h2 h3 (.inr (.inr (.inl h4)))).2
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[well-filtered](../properties/well-filtered.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
[countable-dimensional](../properties/countable-dimensional.md)
space is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

The [zero-dimensional layers](generic-points-countable-layers.md) make
the generic points a relative $G_\delta$ in every singleton closure. The
[component argument](compact-ultrafilter-limits-components.md)
therefore supplies decreasing compact members of each converging
ultrafilter controlling its limits.

Hereditary paracompactness supplies a point-finite refinement on
the non-limit points and makes each closed separable subspace
hereditarily Lindelöf.
The [compact limit selection theorem](compact-ultrafilter-limits-selection.md)
now gives the Fréchet–Urysohn property. $\blacksquare$
