---
name: '$\alpha_3$ in locally compact hereditarily paracompact well-filtered $R_0$ spaces'
kind: implication
hypotheses: [locally-compact, well-filtered, r0, hereditarily-paracompact]
conclusion: alpha-3
status: lean
lean: TopologyByExample.Alpha.CapturesLimits.selection_paracompact
lean_proof: >-
  (@TopologyByExample.Alpha.CapturesLimits.selection_paracompact X t h1 h2 h4 (.inl h3)).1
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
[well-filtered](../properties/well-filtered.md)
[$R_0$](../properties/r0.md) space has
[$\alpha_3$](../properties/alpha-3.md).

## Proof

By $R_0$, every point in a singleton closure generates the same
closed set. Thus the generic points form the whole singleton closure,
a relative $G_\delta$. The
[component argument](compact-ultrafilter-limits-components.md)
supplies decreasing compact members of each converging ultrafilter
controlling its limits.

The [compact limit selection theorem](compact-ultrafilter-limits-selection.md)
for hereditarily paracompact spaces now gives $\alpha_3$.
$\blacksquare$
