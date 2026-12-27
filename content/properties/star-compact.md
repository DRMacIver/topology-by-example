---
name: Star-compact
role: secondary
counted: false
lean: (TopologyByExample.StarCover.StarCompact X)
lean_invariant: TopologyByExample.StarCover.StarCompact.invariant
forms:
  adjective: star-compact
  predicate: is star-compact
  negation: is not star-compact
  plural: are star-compact
  plural_negation: are not star-compact
---
## Definition

For a cover $\mathcal U$ of $X$ and $A\subseteq X$, the **star**
$\operatorname{St}(A,\mathcal U)$ is the union of all members of
$\mathcal U$ meeting $A$.

A space $X$ is **star-compact** if every open cover $\mathcal U$ of $X$
admits a finite subfamily $\mathcal V\subseteq\mathcal U$ with
$\operatorname{St}(\bigcup\mathcal V,\mathcal U)=X$.

## Conventions

Star-compact spaces are also called *1-starcompact*. Some authors call a space
star-compact when a finite set of points suffices, which is
[strong star-compactness](strongly-star-compact.md), and others when some compact
set $K$ satisfies $\operatorname{St}(K,\mathcal U)=X$.

## Motivation

A [quasi-H-closed](../theorems/quasi-h-closed-implies-star-compact.md)
space admits a finite selection whose union meets every nonempty open set.
For star-compactness the selected union need only meet some cover member
through each point. One can also obtain such a selection
[from finitely many points](../theorems/strongly-star-compact-implies-star-compact.md).
