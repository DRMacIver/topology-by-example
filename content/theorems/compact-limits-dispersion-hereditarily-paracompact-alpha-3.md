---
name: '$\alpha_3$ in locally compact hereditarily paracompact well-filtered spaces with a countable dispersion set'
kind: implication
hypotheses: [locally-compact, well-filtered, has-countable-dispersion-set, hereditarily-paracompact]
conclusion: alpha-3
status: lean
lean: TopologyByExample.Alpha.CapturesLimits.selection_paracompact
lean_proof: >-
  (@TopologyByExample.Alpha.CapturesLimits.selection_paracompact X t h1 h2 h4 (.inr (.inr (.inr h3)))).1
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
[well-filtered](../properties/well-filtered.md)
space with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has [$\alpha_3$](../properties/alpha-3.md).

## Proof

The [dispersion set and its complement](generic-points-countable-layers.md)
make the generic points a relative $G_\delta$ in every singleton closure. The
[component argument](compact-ultrafilter-limits-components.md)
therefore supplies decreasing compact members of each converging
ultrafilter controlling its limits.

Hereditary paracompactness supplies a point-finite refinement on
the non-limit points and makes each closed separable subspace
hereditarily Lindelöf.
The [compact limit selection theorem](compact-ultrafilter-limits-selection.md)
now gives $\alpha_3$. $\blacksquare$
