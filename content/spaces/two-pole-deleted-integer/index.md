---
name: Two-pole extension of the deleted integer topology
construction:
  operator: two-pole-extension
  args: [deleted-integer]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TwoPoleExtension (ℕ × WithTopology ℝ ⊤)
  module: TopologyByExample.Operators.TwoPoleDensity
forms:
  subject: the two-pole extension of the deleted integer topology
---
## Definition

Form the [two-pole extension](../../operators/two-pole-extension.md)
of the [deleted integer topology](../deleted-integer/index.md).
In the product presentation, the old open sets are unions of
the blocks $\{n\}\times\mathbb R$. Every open neighbourhood of
either pole contains all these blocks.

## Description

The blocks give a [partition topology](../../theorems/product-partition-topology.md)
on the original space, so the extension is
[nodec](../../theorems/two-pole-extension-nodec.md).
The sets $\mathbb N\times\{k\}$, for $k\in\mathbb N$, are disjoint
and dense in the original space, so the extension is
[ω-resolvable](../../theorems/two-pole-extension-omega-resolvable.md).

Arbitrary intersections of unions of blocks are again unions of blocks.
The extension is therefore
[Alexandrov](../../theorems/two-pole-extension-alexandrov.md)
and, by the nodec property, [aspherical](../../theorems/nodec-implies-aspherical.md).
In the original space the blocks are clopen and indiscrete, hence
are its path components. Its zeroth homology is infinitely generated. Thus the extension
[does not have finitely generated total homology](../../theorems/two-pole-extension-finitely-generated-homology.md).

The extension is [compact](../../theorems/two-pole-extension-compact.md),
hence submetacompact, and has
[dimension at most one](../../theorems/two-pole-extension-dim-at-most-one.md).
It is [path connected](../../theorems/two-pole-extension-path-connected.md),
and each point has a contractible smallest neighbourhood, either
an indiscrete block or the complement of the other pole.
If its fundamental group were finitely generated, the
[finite generation criterion](../../theorems/nodec-path-connected-finitely-generated-fundamental-group-imply-finitely-generated-homology.md)
would give finitely generated total homology.
Consequently the fundamental group is infinitely generated and
[cannot be abelian](../../theorems/nodec-abelian-fundamental-group-imply-finitely-generated-fundamental-group.md).
