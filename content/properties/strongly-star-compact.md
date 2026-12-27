---
name: Strongly star-compact
role: secondary
counted: false
lean: (TopologyByExample.StarCover.StronglyStarCompact X)
lean_invariant: TopologyByExample.StarCover.StronglyStarCompact.invariant
forms:
  adjective: strongly star-compact
  predicate: is strongly star-compact
  negation: is not strongly star-compact
  plural: are strongly star-compact
  plural_negation: are not strongly star-compact
---
## Definition

For a cover $\mathcal U$ of $X$ and $A\subseteq X$, the **star**
$\operatorname{St}(A,\mathcal U)$ is the union of all members of
$\mathcal U$ meeting $A$.

A space $X$ is **strongly star-compact** if every open cover $\mathcal U$ of $X$
admits a finite set $A\subseteq X$ with
$\operatorname{St}(A,\mathcal U)=X$.

## Conventions

Some authors call this property *star-compact*. Here
[star-compact](star-compact.md) means the weaker condition with a finite
subfamily of the cover.

## Motivation

Choosing one point in each member of a finite subcover gives the
[compact case](../theorems/compact-implies-strongly-star-compact.md).
In fact [countable compactness suffices](../theorems/countably-compact-implies-strongly-star-compact.md),
and in a Hausdorff space it is
[necessary](../theorems/t2-strongly-star-compact-implies-countably-compact.md).
