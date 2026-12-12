---
name: The compact-open group of a uniquely homogeneous Noetherian T₁ space
kind: implication
hypotheses: [noetherian, t1, uniquely-homogeneous]
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.compactOpen_of_noetherian_unique
---
## Statement

If a [Noetherian](../properties/noetherian.md) [T₁](../properties/t1.md)
space is [uniquely homogeneous](../properties/uniquely-homogeneous.md),
its [homeomorphism group with the compact-open topology](../properties/compact-open-homeo-group.md)
is a discrete topological group.

## Proof

The empty space has a trivial group. Otherwise fix a point $x$ and a
homeomorphism $f$. The complement of $x$ is compact and the complement
of $f(x)$ is open. Thus the condition
$$
g[X\setminus\{x\}]\subseteq X\setminus\{f(x)\}
$$
defines an open neighbourhood of $f$. Since $g$ is bijective, the
condition says precisely that $g(x)=f(x)$. Unique homogeneity gives
$g=f$, so every singleton is open. Both group operations are therefore
continuous. $\blacksquare$
