---
name: Compact-open topological homeomorphism group
aliases: [compact-open homeomorphism group is a topological group]
role: secondary
lean: TopologyByExample.CompactOpenHomeoGroup X
lean_invariant: TopologyByExample.Homeomorph.compactOpenHomeoGroup_iff
forms:
  noun: a compact-open topological homeomorphism group
  predicate: has a compact-open topological homeomorphism group
  negation: does not have a compact-open topological homeomorphism group
  plural: have a compact-open topological homeomorphism group
  plural_negation: do not have a compact-open topological homeomorphism group
---
## Definition

A space $X$ has a **compact-open topological homeomorphism group** if the group
$\mathrm{Homeo}(X)$ of autohomeomorphisms of $X$, equipped with the subspace
topology inherited from the compact-open topology on $C(X, X)$, is a topological
group, that is, both composition $(f, g) \mapsto g \circ f$ and inversion
$f \mapsto f^{-1}$ are continuous.

The subbasic open sets of the compact-open topology on $\mathrm{Homeo}(X)$ are
the sets $S(K, U) = \{h \in \mathrm{Homeo}(X) \mid h(K) \subseteq U\}$ where
$K \subseteq X$ is [compact](compact.md) and $U \subseteq X$ is open. By Arens's
theorem, every compact [Hausdorff](t2.md) space has a compact-open topological
homeomorphism group.
