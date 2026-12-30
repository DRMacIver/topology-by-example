---
name: Clopen separation from codes for the tips
kind: general
concerns: {properties: [completely-normal, normal, ultranormal]}
status: lean
lean: TopologyByExample.TipExtension.clopen_between
---
## Statement

Suppose every subset of the tips in the
[ultrafilter extension](ultrafilter-tips.md) has a
[code](ultrafilter-tips-normal.md). If
$\overline S\cap T=S\cap\overline T=\varnothing$, there is a
clopen set containing $S$ and missing $T$.
In particular the space is [completely normal](../properties/completely-normal.md)
and [ultranormal](../properties/ultranormal.md).

## Proof

Choose a code $P$ for the tips in $S$ and set
$$
A=(P\cup(S\cap\mathbb N))\setminus(T\cap\mathbb N).
$$
At a tip of $S$ the node part of $T$ is small, so $A$ is large.
At a tip of $T$ both $P$ and the node part of $S$ are small, so $A$
is small. Adjoin to $A$ all tips where it is large. This gives an
open set, and the ultrafilter dichotomy shows its complement is
open too. $\blacksquare$
