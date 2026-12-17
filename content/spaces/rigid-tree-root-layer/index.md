---
name: Root layer of the continuum-sized rigid ultrafilter tree
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RootLayer.X
  module: TopologyByExample.Spaces.RootLayer
forms:
  subject: the root layer of the continuum-sized rigid ultrafilter tree
---
## Definition

Take the subspace consisting of the root and its immediate children in the
[rigid ultrafilter tree of cardinality continuum](../large-rigid-tree-continuum/index.md).
Writing $D=\mathbb R\times\mathbb R\times\mathbb N$ for the children
and $p$ for the ultrafilter assigned to the root, every subset of $D$
is open, and a set containing the root is open precisely when its intersection
with $D$ belongs to $p$. Indeed, any set satisfying these conditions becomes
open in the tree on adjoining all words of length at least two.

## Description

This is an [extremally disconnected](extremally-disconnected.md) analogue
of the [single ultrafilter space](../single-ultrafilter/index.md) with
[continuum many points](cardinality-c.md). The root lies in the closure
of its children but [no countable subset suffices](countable-tightness.md).
