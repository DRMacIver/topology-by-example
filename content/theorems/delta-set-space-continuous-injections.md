---
name: "Continuous injections into $\\Delta$-spaces"
kind: general
concerns: {properties: [delta-set-space]}
status: lean
lean: TopologyByExample.DeltaSetSpace.of_injective
---
## Statement

If $f:X\to Y$ is a continuous injection and $Y$ is a [$\Delta$-space](../properties/delta-set-space.md),
then $X$ is a $\Delta$-space. In particular the property passes to
every subspace.

## Proof

The images of a decreasing sequence with empty intersection still
have empty intersection, by injectivity. Pull back open expansions
of these images along $f$. $\blacksquare$
