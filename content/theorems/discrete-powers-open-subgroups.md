---
name: 'Open subgroups from discrete coordinates'
kind: general
concerns:
  properties: [admits-topological-group-structure, discrete]
status: lean
lean: TopologyByExample.Alpha.CompactTails.of_product
---
## Statement

Let $G$ be a [topological group](../properties/admits-topological-group-structure.md)
whose topology is induced by a homomorphism $f:G\to D^I$ for some
[discrete](../properties/discrete.md) group $D$. Then $G$ is
*nonarchimedean*, meaning that the identity has a neighbourhood base
of open subgroups.

## Proof

For each finite $F\subseteq I$ take the intersection of the kernels
of the coordinates $f_i$ for $i\in F$. It is an open subgroup since
each $f_i$ is continuous and $D$ is discrete. These subgroups form a
base at the identity because fixing finitely many coordinates gives
a neighbourhood base in $D^I$. $\blacksquare$
