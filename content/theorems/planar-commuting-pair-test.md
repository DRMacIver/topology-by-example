---
name: 'Testing for a common fixed point by two-fold compositions'
kind: general
concerns:
  properties: [compact, metrizable, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.simultaneous_iff
---
## Statement

A map $f$ is *nonexpansive* if $|f(x)-f(y)|\le|x-y|$ for all $x,y$.
Let $K$ be a nonempty [compact](../properties/compact.md) subset of
the Euclidean plane. For a commuting family $(f_i)_{i\in I}$ of
nonexpansive maps $K\to K$ the following are equivalent.

1. The family has a common fixed point.
2. Every $f_i$ has a fixed point and every $f_j\circ f_i$ has a
   fixed point.

## Proof

A common fixed point works for each composition. For the converse,
consider the [common ranges](commuting-common-ranges.md)
$A=\bigcap_{i,n} f_i^n(K)$. This set is nonempty. Since
$f_j(f_i^n(x))=f_i^n(f_j(x))$, it is preserved by all the maps.
Each $f_i$ acts on $A$ by an
[isometric embedding](nonexpansive-common-ranges.md).

The fixed point set of any member or two-fold composition is
nonempty by assumption, compact by continuity, and preserved by
every family member by commutativity. It therefore
[meets $A$](commuting-common-ranges.md). The
[isometric case](planar-commuting-isometric.md) gives the desired
common fixed point. $\blacksquare$

A point fixed by $f_i$ and $f_j$ is fixed by their composition.
Hence the second condition holds whenever every two members of the
family, equal or distinct, have a common fixed point.
