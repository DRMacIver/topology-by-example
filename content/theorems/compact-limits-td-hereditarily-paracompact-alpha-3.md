---
name: '$\alpha_3$ in locally compact hereditarily paracompact well-filtered coherent $T_D$ spaces'
kind: implication
hypotheses: [locally-compact, coherent, well-filtered, t-d, hereditarily-paracompact]
conclusion: alpha-3
status: lean
lean: TopologyByExample.Alpha.selection_of_coherent
lean_proof: >-
  (@TopologyByExample.Alpha.selection_of_coherent X t h1 h2 h3 (.inl h4) (.inr (.inl h5))).1
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
[coherent](../properties/coherent.md)
[well-filtered](../properties/well-filtered.md)
[$T_D$](../properties/t-d.md)
space has [$\alpha_3$](../properties/alpha-3.md).

## Proof

Each point is open in its own closure and is the only generic point
there, since $T_D$ implies $T_0$. The
[coherent limit argument](compact-ultrafilter-limits-coherent.md)
therefore supplies decreasing compact members of each converging
ultrafilter controlling its limits.

Hereditary paracompactness supplies a point-finite refinement on
the non-limit points and makes each closed separable subspace
hereditarily Lindelöf.
The [compact limit selection theorem](compact-ultrafilter-limits-selection.md)
now gives $\alpha_3$. $\blacksquare$
