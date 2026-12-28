---
name: Open connected lexicographic cube
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.OpenLexicographicCube.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.OpenLexicographicCube.nontrivial}
lean:
  type: TopologyByExample.OpenLexicographicCube.Space
  module: TopologyByExample.Spaces.OpenLexicographicCube
forms:
  subject: the open connected lexicographic cube
---
## Definition

Remove the least and greatest points of the
[connected lexicographic binary cube](../connected-lexicographic-cube-kappa/index.md)
and give the remaining open interval the subspace topology.

## Description

This is an [almost P-space](almost-p-space.md) in which
[every point is a cut point](cut-point-space.md). As a connected
[linearly ordered space](linearly-orderable.md) it is
[locally compact](../../theorems/connected-linearly-orderable-implies-locally-compact.md).
