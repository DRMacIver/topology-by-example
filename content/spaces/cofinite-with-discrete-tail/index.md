---
name: Cofinite line with a discrete tail
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteWithDiscreteTail
  module: TopologyByExample.Spaces.CofiniteWithDiscreteTail
forms:
  subject: the cofinite line with a discrete tail
---
## Definition

The **cofinite line with a discrete tail** is the disjoint union $X = \mathbb{R} \sqcup \mathbb{N}$ (identifying $\mathbb{R}$ and $\mathbb{N}$ with the two disjoint summands of $X$), equipped with the topology in which a subset $U \subseteq X$ is open if and only if $U = \emptyset$ or $\mathbb{R} \setminus (U \cap \mathbb{R})$ is finite.

This family is a topology on $X$: the whole space $X$ is open because $\mathbb{R} \setminus (X \cap \mathbb{R}) = \emptyset$ is finite; the intersection of two open sets is empty if either is empty and otherwise misses only the union of two finite subsets of $\mathbb{R}$; and any nonempty union of open sets contains a nonempty open member, hence misses at most finitely many points of $\mathbb{R}$.

Equivalently, a subset $F \subseteq X$ is closed if and only if $F = X$ or $F \cap \mathbb{R}$ is finite: the complement $X \setminus F$ is empty precisely when $F = X$, and $\mathbb{R} \setminus ((X \setminus F) \cap \mathbb{R}) = F \cap \mathbb{R}$.

## Description

The cofinite line with a discrete tail is [T₁](t1.md), [hyperconnected](hyperconnected.md), [injectively path connected](injectively-path-connected.md) and [locally injectively path connected](locally-injectively-path-connected.md), yet [not countably metacompact](countably-metacompact.md). Because it has more than one point, it is neither Hausdorff (as [every hyperconnected Hausdorff space has at most one point](../../theorems/hyperconnected-t2-implies-subsingleton.md)) nor biconnected (as [every injectively path connected biconnected space has at most one point](../../theorems/biconnected-injectively-path-connected-implies-subsingleton.md)), while it is strongly connected because [hyperconnected spaces are strongly connected](../../theorems/hyperconnected-implies-strongly-connected.md).
