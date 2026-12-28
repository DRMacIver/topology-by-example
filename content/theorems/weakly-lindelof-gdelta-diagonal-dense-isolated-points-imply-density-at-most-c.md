---
name: Bounding density by counting isolated points
kind: implication
hypotheses: [weakly-lindelof, gdelta-diagonal, dense-isolated-points]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.WeaklyLindelofSpace.density_of_isolated
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md) space with
a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md) and
[dense isolated points](../properties/dense-isolated-points.md)
has [density at most $\mathfrak c$](../properties/density-at-most-c.md).

## Proof

Take the isolated points as the dense set. There are
[at most $\mathfrak c$ of them](weakly-lindelof-gdelta-diagonal-isolated-bound.md).
$\blacksquare$
