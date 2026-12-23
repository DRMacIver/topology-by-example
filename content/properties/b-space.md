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

## Motivation

$B$-spaces sit directly between [Alexandrov](alexandrov.md) spaces and [$C$-spaces](c-space.md) in the hierarchy of order-theoretic topological spaces. While every principal upper set is open in an Alexandrov space, a $B$-space requires only that the open principal upper sets generate the topology; in domain theory, these are precisely the spaces whose open-set lattice is completely distributive and algebraic. Every [discrete](discrete.md) space and every Alexandrov space is a $B$-space, and every $B$-space is a $C$-space.
