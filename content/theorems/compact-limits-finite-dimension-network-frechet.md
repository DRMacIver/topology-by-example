---
name: 'Fréchet selection in locally compact finite-dimensional $R_0$ spaces with a $\sigma$-locally finite network'
kind: implication
hypotheses: [locally-compact, r0, finite-dimensional, sigma-locally-finite-network]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.selection_of_finite_dimension
lean_proof: >-
  (@TopologyByExample.Alpha.selection_of_finite_dimension X t h1 h2 h3 (.inr (.inr h4))).2
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md)
space with a [$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md)
is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

By the [finite-dimensional limit bound](compact-ultrafilter-limits-finite-dimension.md),
each ultrafilter converging to $x$ contains a compact neighbourhood
in which every one of its limits is indistinguishable from $x$.
Use this neighbourhood at every step of the decreasing sequence.

The network gives a countable network on each compact subspace,
so these subspaces are hereditarily Lindelöf.
The [compact limit selection theorem](compact-ultrafilter-limits-selection.md)
now gives the Fréchet–Urysohn property. $\blacksquare$
