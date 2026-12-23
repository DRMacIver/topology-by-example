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

In an [Alexandrov](../theorems/alexandrov-implies-b-space.md) space every principal upper set is open. A $B$-space keeps only what is needed to describe the topology this way: the principal upper sets that are open form a base. Every $B$-space is a [$C$-space](../theorems/b-space-implies-c-space.md) and has a [base of compact open sets](../theorems/b-space-implies-compact-open-basis.md), and [these two properties together characterise $B$-spaces](../theorems/c-space-compact-open-basis-implies-b-space.md). The [right order topology on the reals](../spaces/right-order-reals/index.md) is a $C$-space but not a $B$-space.
