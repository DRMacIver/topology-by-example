---
name: 'Locally compact, well-filtered, hereditarily paracompact $T_D$ spaces are Fréchet–Urysohn'
kind: implication
hypotheses: [locally-compact, well-filtered, hereditarily-paracompact, t-d]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.CapturesLimits.selection_paracompact
lean_proof: >-
  (@TopologyByExample.Alpha.CapturesLimits.selection_paracompact X t h1 h2 h3 (.inr (.inl h4))).2
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[well-filtered](../properties/well-filtered.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$T_D$](../properties/t-d.md)
space is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Each point is open in its own closure and is the only generic point
there, since $T_D$ implies $T_0$. The
[component argument](compact-ultrafilter-limits-components.md)
therefore supplies decreasing compact members of each converging
ultrafilter controlling its limits.

Hereditary paracompactness supplies a point-finite refinement on
the non-limit points and makes each closed separable subspace
hereditarily Lindelöf.
The [compact limit selection theorem](compact-ultrafilter-limits-selection.md)
now gives the Fréchet–Urysohn property. $\blacksquare$
