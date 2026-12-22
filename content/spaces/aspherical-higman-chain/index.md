---
name: Two-sided chain of finite aspherical acyclic spaces with nonabelian fundamental group
family: bead-chains
hypothesis: [acyclic, nonabelian, t0, aspherical]
witness:
  X: TopologyByExample.FinitePoset.HigmanAspherical.hopCode.Space
  p: TopologyByExample.FinitePoset.HigmanAspherical.hopPoint
witness_proofs:
  acyclic: TopologyByExample.FinitePoset.HigmanAspherical.hop_acyclic
  nonabelian: TopologyByExample.FinitePoset.HigmanAspherical.hop_nonabelian
  t0: 'by infer_instance'
  aspherical: TopologyByExample.FinitePoset.HigmanAspherical.asphericalSpace_hop
order: 3
example: the opposite four-block order with the upper set topology, marked at point zero
example_name: the two-sided chain of aspherical Higman spaces
construction: base
forms:
  subject: a chain of finite aspherical acyclic spaces with nonabelian fundamental group
---
## Definition

Take the [two-sided chain](../../families/bead-chains/index.md) of an
acyclic aspherical finite $T_0$ space with nonabelian fundamental group.

For example, reverse the $161$-point order defining the
[four-block complex](../higman-four-block-complex/index.md), take
the upper set topology and mark any one point. Reversing the order
leaves the simplices of the order complex unchanged. The comparison
with its realisation gives the same homotopy groups and homology.

## Description

The chain is [aspherical](../../families/bead-chains/values/aspherical.md)
and [acyclic](../../families/bead-chains/values/acyclic.md).
Its fundamental group is
[torsion-free](../../families/bead-chains/values/torsion-free-fundamental-group.md)
and [infinitely generated](../../families/bead-chains/values/finitely-generated-fundamental-group.md).
