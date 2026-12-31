---
name: 'Fréchet–Urysohn selection in locally compact hereditarily paracompact well-filtered $R_0$ spaces'
kind: implication
hypotheses: [locally-compact, well-filtered, r0, hereditarily-paracompact]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.CapturesLimits.selection_paracompact
lean_proof: >-
  (@TopologyByExample.Alpha.CapturesLimits.selection_paracompact X t h1 h2 h4 (.inl h3)).2
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
[well-filtered](../properties/well-filtered.md)
[$R_0$](../properties/r0.md) space is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

By $R_0$, every point in a singleton closure generates the same
closed set. Thus the generic points form the whole singleton closure,
a relative $G_\delta$. The
[component argument](compact-ultrafilter-limits-components.md)
supplies decreasing compact members of each converging ultrafilter
controlling its limits.

The [compact limit selection theorem](compact-ultrafilter-limits-selection.md)
for hereditarily paracompact spaces now gives the Fréchet–Urysohn property.
$\blacksquare$
