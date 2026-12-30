---
name: 'Fréchet selection in locally compact well-filtered coherent $T_D$ spaces with a $\sigma$-locally finite network'
kind: implication
hypotheses: [locally-compact, coherent, well-filtered, t-d, sigma-locally-finite-network]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.selection_of_coherent
lean_proof: >-
  (@TopologyByExample.Alpha.selection_of_coherent X t h1 h2 h3 (.inl h4) (.inr (.inr h5))).2
---
## Statement

Every [locally compact](../properties/locally-compact.md)
[coherent](../properties/coherent.md)
[well-filtered](../properties/well-filtered.md)
[$T_D$](../properties/t-d.md)
space with a [$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md)
is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Each point is open in its own closure and is the only generic point
there, since $T_D$ implies $T_0$. The
[coherent limit argument](compact-ultrafilter-limits-coherent.md)
therefore supplies decreasing compact members of each converging
ultrafilter controlling its limits.

The network gives a countable network on each compact subspace,
so these subspaces are hereditarily Lindelöf.
The [compact limit selection theorem](compact-ultrafilter-limits-selection.md)
now gives the Fréchet–Urysohn property. $\blacksquare$
