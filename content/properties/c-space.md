---
name: '$C$-space'
aliases: [locally supercompact, '$\alpha$-space']
role: secondary
lean: TopologyByExample.CSpace X
lean_invariant: TopologyByExample.Homeomorph.cSpace_iff
forms:
  adjective: '$C$-space'
  predicate: 'is a $C$-space'
  negation: 'is not a $C$-space'
  plural: 'are $C$-spaces'
  plural_negation: 'are not $C$-spaces'
---
## Definition

For a point $y$ of a topological space $X$, the *principal upper set* $\uparrow y = \{z \in X : y \in \overline{\{z\}}\}$ is the intersection of all open sets containing $y$.

A space $X$ is a **$C$-space** if for every open set $U \subseteq X$ and every $x \in U$, there exists $y \in U$ such that $x \in \operatorname{int}(\uparrow y)$.

Equivalently, every point of $X$ has a neighbourhood base consisting of principal upper sets $\uparrow y$: since every open set is upward-closed under the specialisation preorder, $y \in U$ implies $\uparrow y \subseteq U$, so $x \in \operatorname{int}(\uparrow y) \subseteq \uparrow y \subseteq U$.

## Motivation

$C$-spaces generalise [Alexandrov](alexandrov.md) spaces and [$B$-spaces](b-space.md) by asking only that principal upper sets form local neighbourhood bases, without requiring those upper sets to be open. In domain theory and point-free topology, $C$-spaces are characterised by having a completely distributive lattice of open sets, and they coincide with the locally supercompact spaces. Studying $C$-spaces alongside Alexandrov spaces and $B$-spaces clarifies how order-theoretic continuity properties translate into topological neighbourhood bases.
