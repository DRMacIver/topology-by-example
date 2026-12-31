---
name: 'A filter tree is σ-closed-discrete exactly when some countable intersection of filter members is empty'
kind: general
concerns: {properties: [sigma-closed-discrete, every-subset-gdelta]}
status: lean
lean: TopologyByExample.FilterTree.sigma_closed_discrete_iff
---
## Statement

A [filter tree](filter-tree-monotonically-normal.md) is
[σ-closed-discrete](../properties/sigma-closed-discrete.md)
if and only if some sequence of filter members has empty intersection.

## Proof

Suppose $A_n$ are filter members with empty intersection. Put
$D_n=I\setminus\bigcap_{i\le n}A_i$. Words all of whose letters are
in $D_n$ form a closed discrete set. The star at any word allowing
just $I\setminus D_n$ meets this set at most in its centre. These
sets cover all words since the $D_n$ increase to $I$ and words
are finite.

Conversely, in a σ-closed-discrete space
[every subset is a countable intersection of open sets](sigma-closed-discrete-implies-every-subset-gdelta.md).
Write the root singleton as such an intersection and take a basic
star inside each open set at the root. The allowed sets of these
stars have empty intersection, since a common letter would put
the corresponding child in every open set. $\blacksquare$
