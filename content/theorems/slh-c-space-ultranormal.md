---
name: Strongly locally homogeneous C-spaces are ultranormal
kind: implication
hypotheses: [strongly-locally-homogeneous, c-space]
conclusion: ultranormal
status: lean
lean: TopologyByExample.StrongLocalNested.ultra
---
## Statement

Every [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[$C$-space](../properties/c-space.md) is
[ultranormal](../properties/ultranormal.md).

## Proof

Let $A,D$ be disjoint closed sets. The relation
$$
R=(X\times X)\setminus(A\times D)
$$
is an open neighbourhood of the diagonal. The
[interiors of principal upper sets](slh-c-space-nested-base.md)
form a base in which intersecting members are comparable by inclusion.
Thus $R$ contains an [equivalence relation](nested-base-diagonal.md)
$S$ which is itself a neighbourhood of the diagonal.

Each equivalence class is open, since a point $x$ has an open neighbourhood
$V$ with $V\times V\subseteq S$. No class meets both $A$ and $D$.
The union of the classes meeting $A$ is therefore open, contains $A$
and misses $D$. Its complement is also a union of classes, so it is
clopen. $\blacksquare$
