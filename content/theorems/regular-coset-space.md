---
name: Regularity of a coset space
kind: general
concerns:
  properties: [regular, admits-topological-group-structure]
status: lean
lean: TopologyByExample.DispersionCosets.regular_cosets
---
## Statement

For any subgroup $H$ of a [topological group](../properties/admits-topological-group-structure.md)
$G$, the space $G/H$ of left cosets is [regular](../properties/regular.md).

## Proof

The projection $q:G\to G/H$ is open, since the saturation of an open
set is a union of right translates. For a neighbourhood $W$ of $q(x)$
choose a neighbourhood $U$ of the identity with
$q(a^{-1}bx)\in W$ for all $a,b\in U$, using continuity at $(1,1)$.
Then $q(Ux)$ is a neighbourhood of $q(x)$. If $q(z)$ is in its
closure, the neighbourhood $q(Uz)$ meets $q(Ux)$. Thus $q(az)=q(bx)$
for some $a,b\in U$, giving $q(z)=q(a^{-1}bx)\in W$. This places the
closure of $q(Ux)$ inside $W$. $\blacksquare$
