---
name: '$\alpha_3$ in locally compact hereditarily paracompact well-filtered coherent spaces with a countable dispersion set'
kind: implication
hypotheses: [locally-compact, coherent, well-filtered, has-countable-dispersion-set, hereditarily-paracompact]
conclusion: alpha-3
status: lean
lean: TopologyByExample.Alpha.selection_of_coherent
lean_proof: >-
  (@TopologyByExample.Alpha.selection_of_coherent X t h1 h2 h3 (.inr (.inr h4)) (.inr (.inl h5))).1
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
[coherent](../properties/coherent.md)
[well-filtered](../properties/well-filtered.md)
space with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has [$\alpha_3$](../properties/alpha-3.md).

## Proof

The [dispersion set and its complement](generic-points-countable-layers.md)
make the generic points a relative $G_\delta$ in every singleton closure. The
[coherent limit argument](compact-ultrafilter-limits-coherent.md)
therefore supplies decreasing compact members of each converging
ultrafilter controlling its limits.

Hereditary paracompactness supplies a point-finite refinement on
the non-limit points and makes each closed separable subspace
hereditarily Lindelöf.
The [compact limit selection theorem](compact-ultrafilter-limits-selection.md)
now gives $\alpha_3$. $\blacksquare$
