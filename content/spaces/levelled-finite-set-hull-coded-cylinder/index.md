---
name: "Levelled finite-set hull of the coded cylinder space"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.SatSQ.LevelledHullCodedCylinder"
  module: TopologyByExample.Spaces.LevelledHullCodedCylinder
---
## Definition

Let $H$ be the [coded cylinder space](../coded-cylinder-space/index.md) and $L=(0,1)$. The points
of $X$ are the pairs $(h,y)$ with $h\in H$ and $y\in L$, together with a point $z_{G,t}$ for each
finite nonempty set $G\subseteq H$ and each $t\in L$. A set $S\subseteq X$ is open when both of the
following hold.

- For every $(h,y)\in S$ there are an open set $N\ni h$ of $H$ and a real number $a>y$ such that
  $(h',y')\in S$ whenever $h'\in N$, $y'\in L$ and $y'<a$.
- If $z_{G,t}\in S$, then $(h,t)\in S$ for every $h\in G$, and $z_{G',t'}\in S$ for every nonempty
  $G'\subseteq G$ and every $t'\in L$ with $t'\le t$.

Both conditions pass to arbitrary unions. They pass to the intersection of two sets, taking the
intersection of the two sets $N$ and the smaller of the two numbers $a$ in the first condition. The
empty set and $X$ satisfy them, so this is a topology.

For a point $p$ write $G_p=\{h\}$ and $t_p=y$ if $p=(h,y)$, and $G_p=G$ and $t_p=t$ if
$p=z_{G,t}$. For an open set $M\subseteq H$ and a real number $s$, write
$R(M,s)=\{(h,y):h\in M,\ y<s\}$. It is open, since its points satisfy the first condition with
$N=M$ and $a=s$, and it contains no point $z_{G,t}$.

## Description

The space is [ultraconnected](ultraconnected.md), [core-compact](core-compact.md) and
[T₀](t0.md). Yet [no point $(e,y)$ over the empty word $e$ has a compact
neighbourhood](weakly-locally-compact.md), so the space is not weakly locally compact. Since it is
core-compact, it is therefore
[not completely normal](../../theorems/completely-normal-core-compact-implies-weakly-locally-compact.md)
and [not paracompact](../../theorems/core-compact-paracompact-implies-locally-relatively-compact.md),
although it is [normal](../../theorems/ultraconnected-implies-normal.md). It is
[not hyperconnected](hyperconnected.md).
