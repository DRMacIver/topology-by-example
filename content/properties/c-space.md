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

$C$-spaces generalise [Alexandrov](alexandrov.md) spaces and [$B$-spaces](../theorems/b-space-implies-c-space.md). Principal upper sets still give arbitrarily small neighbourhoods of each point, but they need no longer be open. Every $C$-space is [locally compact](../theorems/c-space-implies-locally-compact.md) and [locally contractible](../theorems/c-space-implies-locally-contractible.md). They also arise in order theory: a $C$-space that is also a [$d$-space](d-space.md) is [sober](../theorems/c-space-d-space-implies-sober.md) and has the [Scott topology](../theorems/c-space-d-space-implies-scott.md) of its specialisation order.
