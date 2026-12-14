---
value: false
status: lean
lean: TopologyByExample.Ellentuck.not_countablyMetacompactSpace
---
Code the natural numbers as pairs, so that a point of the Ellentuck space may contain the graph of a function $f : \mathbb{N} \to \mathbb{N}$, or a tail of it. Colour the functions $\mathbb{N} \to \mathbb{N}$ by natural numbers so that every colour class is nonmeagre in Baire space $\mathbb{N}^{\mathbb{N}}$ and functions that agree eventually have the same colour. For each $n$, let $F_n$ be the set of points that are partial graphs (no argument has two values) and contain a tail of the graph of some function of colour at least $n$. These sets are closed and decreasing with empty intersection.

Suppose that open sets $U_n \supseteq F_n$ are given. Build an increasing sequence of finite stems inside a decreasing sequence of reservoirs: at stage $n$, a nonmeagre set of functions of colour $n$ provides a finite block that can be added to the stem so that the whole basic neighbourhood lies in $U_n$, and a Baire category argument keeps infinitely many such blocks available for every later stage. The union of the stems is a point in every $U_n$. So no choice of open supersets has empty intersection, and the space is not countably metacompact by the [characterisation through decreasing closed sets](../../theorems/countably-metacompact-decreasing-closed-sets.md). $\blacksquare$

By the [equivalence with van Douwen's space](results/van-douwen-omega.md), $\Omega$ is not countably metacompact either.
