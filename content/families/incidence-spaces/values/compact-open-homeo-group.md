---
property: compact-open-homeo-group
value: true
status: lean
lean: TopologyByExample.Spaces.Incidence.compactOpen
lean_proof: "TopologyByExample.Spaces.Incidence.compactOpen M.sharp"
---
Fix a point $x$. Its complement is [compact](noetherian.md) and
[open](t1.md). For a homeomorphism $f$, the compact-open requirement
$$
g[G\setminus\{x\}]\subseteq G\setminus\{f(x)\}
$$
forces $g(x)=f(x)$ by surjectivity, hence $g=f$ by
[unique homogeneity](uniquely-homogeneous.md). The compact-open topology
is discrete, so composition and inversion are continuous. $\blacksquare$
