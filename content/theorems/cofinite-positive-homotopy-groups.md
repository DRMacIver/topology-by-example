---
name: 'Positive homotopy groups of cofinite spaces vanish'
kind: general
concerns:
  properties: [has-cofinite-topology, aspherical, finite-fundamental-group, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.HasCofiniteTopology.subsingleton_homotopyGroup
---
## Statement

Every positive-dimensional homotopy group of a space with the
[cofinite topology](../properties/has-cofinite-topology.md) is trivial.

## Proof

If every path is constant, every map of a cube is constant by path
connectedness of the cube. Otherwise take two based maps of the
$n$-cube with the boundary sent to the base point. They agree on the
closed boundary, so they are [homotopic relative to it](cofinite-path-relative-homotopy.md). $\blacksquare$
