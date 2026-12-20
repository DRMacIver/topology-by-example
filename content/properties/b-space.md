---
name: '$B$-space'
aliases: [locally finitary]
role: secondary
lean: TopologyByExample.BSpace X
lean_invariant: TopologyByExample.Homeomorph.bSpace_iff
forms:
  adjective: '$B$-space'
  predicate: 'is a $B$-space'
  negation: 'is not a $B$-space'
  plural: 'are $B$-spaces'
  plural_negation: 'are not $B$-spaces'
---
## Definition

For a point $y$ of a topological space $X$, the *[principal upper set](../glossary/specialisation-preorder.md)* $\uparrow y = \{z \in X : y \in \overline{\{z\}}\}$ is the intersection of all open sets containing $y$.

A space $X$ is a **$B$-space** if the open principal upper sets form a base for its topology: for every open set $U \subseteq X$ and every $x \in U$, there exists $y \in U$ such that $\uparrow y$ is open and $x \in \uparrow y$.
