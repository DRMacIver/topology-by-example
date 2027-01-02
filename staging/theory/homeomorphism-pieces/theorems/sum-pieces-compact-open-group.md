---
name: The compact-open topology on the homeomorphisms of a sum with invariant summands
kind: general
status: lean
lean: TopologyByExample.SumPieces.compactOpen_sigma_iff_of_image
concerns:
  properties: [compact-open-homeo-group]
---
## Statement

Let $Z$ be the disjoint sum of a family $(A_i)_{i\in I}$ of spaces such that every homeomorphism of $Z$ maps each $A_i$ onto itself. Then $Z$ has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md) if and only if every $A_i$ has one.

## Proof

Give all homeomorphism groups the compact-open topology, and let $r_i\colon\mathrm{Homeo}(Z)\to\mathrm{Homeo}(A_i)$ be the restriction. By hypothesis the maps $r_i$ define an
isomorphism of groups $r\colon\mathrm{Homeo}(Z)\to\prod_i\mathrm{Homeo}(A_i)$. We show that $r$ is a homeomorphism.

If $C\subseteq A_i$ is compact and $U\subseteq A_i$ is open, then $r_i(f)(C)\subseteq U$ means that $f(C)\subseteq U$. So $r_i$
is continuous. Conversely let $C\subseteq Z$ be compact and $U\subseteq Z$ open. The set $C$ meets only finitely many $A_i$, and
each $C_i=C\cap A_i$ is compact. We have $f(C)\subseteq U$ if and only if $r_i(f)(C_i)\subseteq U\cap A_i$ for these finitely many $i$. So $r^{-1}$ is continuous.

*If every $A_i$ has such a group.* A product of topological groups is a topological group, so $\mathrm{Homeo}(Z)$ is one.

*If $Z$ has such a group.* The group $\mathrm{Homeo}(A_i)$ embeds as a factor in the product, by extending homeomorphisms with the identity. A subgroup of a
topological group is a topological group. $\blacksquare$
