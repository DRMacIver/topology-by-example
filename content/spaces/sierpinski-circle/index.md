---
name: 'Sierpiński circle'
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.SierpinskiCircle.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.SierpinskiCircle.nontrivial
lean:
  type: TopologyByExample.SierpinskiCircle
  module: TopologyByExample.Spaces.SierpinskiCircle
forms:
  subject: 'the Sierpiński circle'
---
## Definition

Let $S^1 = \{z \in \mathbb{C} : |z| = 1\}$ be the [circle](../circle/index.md), and fix the point $-1 \in S^1$. The underlying set of the **Sierpiński circle** is the disjoint union $X = \{d\} \sqcup S^1$, obtained by adjoining a duplicate point $d$ of $-1$. Write $\iota : S^1 \to X$ for the canonical inclusion and $\pi : X \to S^1$ for the retraction defined by $\pi(d) = -1$ and $\pi(\iota(z)) = z$ for $z \in S^1$.

A subset $U \subseteq X$ is open if and only if $\iota^{-1}(U)$ is open in $S^1$ and whenever $d \in U$ one also has $\iota(-1) \in U$.

These sets form a topology on $X$: both $\emptyset$ and $X$ satisfy the two conditions; arbitrary unions preserve both conditions because $\iota^{-1}$ commutes with unions and any union containing $d$ has a member containing $d$ and hence $\iota(-1)$; and finite intersections preserve both conditions because $\iota^{-1}$ commutes with intersections and if $d \in U \cap V$ then $\iota(-1) \in U \cap V$. The inclusion $\iota : S^1 \to X$ is an open embedding onto $X \setminus \{d\}$, and the retraction $\pi : X \to S^1$ is continuous.

## Description

The Sierpiński circle is [T₀](t0.md), [not T₁](t1.md), [completely normal](completely-normal.md), [compact](compact.md), [injectively path connected](injectively-path-connected.md), and [locally path connected](locally-path-connected.md), while it is [not locally injectively path connected](locally-injectively-path-connected.md) and [not strongly connected](strongly-connected.md), and it [has a closed point](has-closed-point.md). Because it is compact, it is countably compact (since [compact spaces are countably compact](../../theorems/compact-implies-countably-compact.md)), hence countably paracompact (since [countably compact spaces are countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md)) and countably metacompact (since [countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md)). Because it is T₀ and not T₁, it is not R₀ (since [T₀ R₀ spaces are T₁](../../theorems/r0-t0-implies-t1.md)) and hence neither regular (since [regular spaces are R₀](../../theorems/regular-implies-r0.md)) nor perfectly normal (since [perfectly normal spaces are R₀](../../theorems/perfectly-normal-implies-r0.md)). Because it is injectively path connected with at least two points, it is neither biconnected (since [injectively path connected biconnected spaces have at most one point](../../theorems/biconnected-injectively-path-connected-implies-subsingleton.md)) nor scattered (since [injectively path connected scattered spaces have at most one point](../../theorems/injectively-path-connected-scattered-implies-subsingleton.md)).
