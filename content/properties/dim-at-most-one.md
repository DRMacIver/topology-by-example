---
name: Dimension at most one
aliases: [covering dimension at most $1$]
role: secondary
lean: TopologyByExample.DimAtMostOneSpace X
lean_invariant: TopologyByExample.Homeomorph.dimAtMostOneSpace_iff
forms:
  adjective: of dimension at most one
  predicate: has dimension at most one
  negation: does not have dimension at most one
  plural: have dimension at most one
  plural_negation: do not have dimension at most one
---
## Definition

A space $X$ has **covering dimension at most $n$** ($\dim X \le n$) if every
finite open cover $(U_i)_{i < m}$ of $X$ admits an open shrinking
$(V_i)_{i < m}$ with $V_i \subseteq U_i$ and $\bigcup_{i < m} V_i = X$ such
that every point $x \in X$ belongs to at most $n + 1$ of the sets $V_i$.

A space $X$ has **dimension at most one** if $\dim X \le 1$, that is, every
finite open cover admits an open shrinking of order at most $2$.

## Motivation

Covering dimension at most one is the first step beyond dimension zero, and is the property expected of curves, such as the [circle](../spaces/circle/index.md). It holds in every [ultranormal](../theorems/ultranormal-implies-dim-at-most-one.md) space and in every [generalised ordered](../theorems/go-space-implies-dim-at-most-one.md) space. In [R₁](r1.md) spaces it has consequences for homotopy and homology: such a space is [aspherical](../theorems/r1-dimension-one-aspherical.md), and its [homology is torsion-free](../theorems/r1-dimension-one-torsion-free-homology.md).
