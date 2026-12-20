---
name: Covering dimension exactly one
status: lean
order: 3
lean: TopologyByExample.MarkedSheets.MarkerTripleNat.dimension
---
## Statement

The tripled marked dispersion tree over the natural numbers has
covering dimension one.

## Proof

The space has [dimension at most one](../dim-at-most-one.md).
It is [connected](../has-dispersion-point.md) and has distinct
points $a,b$. If it had dimension zero, the cover by the complements
of $a$ and $b$ would admit a disjoint open shrinking. Both sets of
the shrinking must be nonempty, which would disconnect the space.
$\blacksquare$
