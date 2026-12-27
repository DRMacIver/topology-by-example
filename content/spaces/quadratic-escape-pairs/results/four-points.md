---
name: 'The obstruction at four points'
status: lean
lean: TopologyByExample.QuadraticEscapePairs.no_long_configuration_section
order: 100
---
## Statement

For $k\ge4$, no continuous map from $\mathcal E$ to the
space of ordered configurations of $k$ distinct points in the plane
admits a section up to homotopy.

## Proof

Put the first point at the origin and the remaining points
on circles of radii $1,\ldots,k-1$ about it. Vary the first three
angles independently, keeping any remaining ones fixed. Reading
the directions from the first point to the next three defines a
retraction onto this three-torus.

Its top rational homology is nonzero, so the configuration space
also has nonzero third homology. A homotopy section would inject
that group into the [zero group](higher.md). $\blacksquare$
