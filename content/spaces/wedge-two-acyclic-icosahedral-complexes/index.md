---
name: "Wedge of two acyclic binary icosahedral 2-complexes"
aliases: []
construction: base
lean:
  type: TopologyByExample.WedgeTwoIcosahedral.Space
  module: TopologyByExample.Spaces.WedgeTwoAcyclicIcosahedralComplexes
forms:
  subject: the wedge of two acyclic binary icosahedral 2-complexes
---
## Definition

Let $P$ be the 77-element finite partial order whose geometric realisation is the [acyclic binary icosahedral 2-complex](../poincare-homology-sphere-minus-open-ball/index.md) $K = |\mathcal{K}(P)|$, and fix a maximal element $p \in P$. Let $W$ be the 153-element partial order obtained by gluing two copies of $P$ along $p$, keeping the order of $P$ within each copy and declaring non-$p$ elements of opposite copies incomparable. The space $X$ is the geometric realisation $|\mathcal{K}(W)|$ of the order complex of $W$, which is the wedge $K \vee K$ of two copies of $K$ joined at the vertex $p$.

## Description

The space is [acyclic](acyclic.md) and therefore [rationally acyclic](../../theorems/acyclic-implies-rationally-acyclic.md), [path connected](../../theorems/rationally-acyclic-implies-path-connected.md), with [trivial first homology](../../theorems/acyclic-implies-trivial-first-homology.md), [torsion-free homology](../../theorems/acyclic-implies-torsion-free-homology.md), and [finitely generated homology](../../theorems/acyclic-implies-finitely-generated-homology.md). Its fundamental group is the free product of two copies of the binary icosahedral group, which is infinite, so the space [does not have a finite fundamental group](finite-fundamental-group.md), and hence is [not simply connected](../../theorems/simply-connected-implies-finite-fundamental-group.md) and [not contractible](../../theorems/contractible-implies-simply-connected.md).
