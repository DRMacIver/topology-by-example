---
name: Codes for the sets of tips give clopen separation of separated sets
kind: general
concerns: {properties: [completely-normal, normal, ultranormal]}
status: lean
lean: TopologyByExample.TipExtension.clopen_between
---
## Statement

Let $X$ be the [extension by ultrafilter tips](ultrafilter-tips.md) of a
family $(U_i)_{i\in I}$. Suppose every $B\subseteq I$ has a *code*, a set
$P\subseteq\mathbb N$ with $P\in U_i$ exactly when $i\in B$. If
$\overline S\cap T=S\cap\overline T=\varnothing$, there is a clopen set containing $S$ and missing $T$.

## Proof

Call a set of nodes large at a tip if it belongs to the ultrafilter
there, and small otherwise. Choose a code $P$ for the tips in $S$ and set
$$
A=(P\cup(S\cap\mathbb N))\setminus(T\cap\mathbb N).
$$
At a tip of $S$ the node part of $T$ is small, so $A$ is large.
At a tip of $T$ both $P$ and the node part of $S$ are small, so $A$
is small. Adjoin to $A$ all tips where it is large. This gives an
open set, and the ultrafilter dichotomy shows its complement is
open too. $\blacksquare$

In particular the space is [completely normal](../properties/completely-normal.md)
and [ultranormal](../properties/ultranormal.md).
