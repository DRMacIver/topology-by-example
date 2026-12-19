---
name: "Every size in the countable dispersion spectrum occurs with full discrete extent"
kind: general
concerns:
  properties: [arc-connected, has-countable-dispersion-set, closed-discrete-continuum, cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.ArcConnectedSpace.exists_with_closed_discrete
---
## Statement

If $\mathfrak c\le\kappa\le 2^{\mathfrak c}$, there is an
arc-connected space of size $\kappa$ with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
and a closed discrete subspace of size $\kappa$.

## Proof

The [binary tree example](arc-binary-dispersion-beta.md) has a
closed discrete subset of size $2^{\mathfrak c}$. Choose $\kappa$
points of this subset. They are still closed discrete in the whole
space. Take an [arc-connected subspace of size $\kappa$](arc-connected-closed-hull.md)
containing these points. Intersecting the dispersion set with the
subspace [preserves countable dispersion](dispersion-injection-pullback.md). $\blacksquare$
