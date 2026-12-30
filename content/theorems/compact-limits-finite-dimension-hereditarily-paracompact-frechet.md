---
name: 'Fréchet selection in locally compact hereditarily paracompact finite-dimensional $R_0$ spaces'
kind: implication
hypotheses: [locally-compact, r0, finite-dimensional, hereditarily-paracompact]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.selection_of_finite_dimension
lean_proof: >-
  (@TopologyByExample.Alpha.selection_of_finite_dimension X t h1 h2 h3 (.inr (.inl h4))).2
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
[finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md)
space is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

By the [finite-dimensional limit bound](compact-ultrafilter-limits-finite-dimension.md),
each ultrafilter converging to $x$ contains a compact neighbourhood
in which every one of its limits is indistinguishable from $x$.
Use this neighbourhood at every step of the decreasing sequence.

Hereditary paracompactness supplies a point-finite refinement on
the non-limit points and makes each closed separable subspace
hereditarily Lindelöf.
The [compact limit selection theorem](compact-ultrafilter-limits-selection.md)
now gives the Fréchet–Urysohn property. $\blacksquare$
