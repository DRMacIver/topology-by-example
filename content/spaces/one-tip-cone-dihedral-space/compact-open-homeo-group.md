---
value: false
status: lean
lean: TopologyByExample.ConeDihedral.WithTips.bad
lean_proof: "TopologyByExample.ConeDihedral.WithTips.bad (n := 1)"
---
Write $X$ for the original space and $Z$ for the extension.
Extending homeomorphisms of $X$ by the identity gives a topological
embedding of $\operatorname{Homeo}(X)$ into $\operatorname{Homeo}(Z)$
in the compact-open topologies. Indeed, a test $h[K]\subseteq U$ on
$Z$ is either impossible for these extensions because of a fixed point,
or just the test $h[K\cap X]\subseteq U\cap X$ on $X$.
The trace $K\cap X$ is [compact](countable-homeomorphism-group.md).
Conversely each test on $X$ is one on $Z$ since $X$ is open.

A subgroup of a topological group would be a topological group in the
subspace topology, contradicting the
[compact-open obstruction on $X$](../cone-dihedral-space/compact-open-homeo-group.md).
$\blacksquare$
