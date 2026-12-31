---
name: 'The compact-open homeomorphism group is a topological group on Čech-complete spaces with open orbits and commuting homeomorphisms'
kind: implication
hypotheses: [open-orbits, abelian-homeomorphism-group, cech-complete]
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.Alpha.Feathered.compact_open_of_cech
lean_proof: "@TopologyByExample.Alpha.Feathered.compact_open_of_cech X t h1 h2 h3"
---
## Statement

Suppose $X$ has [open orbits](../properties/open-orbits.md)
and an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
If $X$ is [Čech complete](../properties/cech-complete.md), its
[compact-open homeomorphism group](../properties/compact-open-homeo-group.md)
is a topological group.

## Proof

Write $H=\mathrm{Homeo}(X)$. Every orbit
[admits a compatible topological group structure](cech-complete-abelian-orbit-groups.md).
By [joint evaluation](abelian-open-orbit-groups-evaluation.md),
the map $(f,g,x)\mapsto g(f(x))$ is continuous on $H\times H\times X$.

Let $K\subseteq X$ be compact and $U\subseteq X$ open with
$g(f(K))\subseteq U$. The tube lemma gives a neighbourhood of
$(f,g)$ whose product with $K$ maps into $U$. This proves
continuity of composition on compact-open subbasic sets. Inversion
is the identity because
[every homeomorphism squares to the identity](cech-complete-open-orbits-involutions.md).
$\blacksquare$
