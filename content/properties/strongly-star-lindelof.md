---
name: Strongly star-Lindelöf
aliases: [Countable weak extent]
role: secondary
counted: false
lean: (TopologyByExample.StarCover.StronglyStarLindelof X)
lean_invariant: TopologyByExample.StarCover.StronglyStarLindelof.invariant
references:
  - {source: encyclopedia-general-topology, locator: "p. 41", note: "uses star-Lindelöf for the condition with a countable set of points"}
forms:
  adjective: strongly star-Lindelöf
  predicate: is strongly star-Lindelöf
  negation: is not strongly star-Lindelöf
  plural: are strongly star-Lindelöf
  plural_negation: are not strongly star-Lindelöf
---
## Definition

For a cover $\mathcal U$ of $X$ and $A\subseteq X$, the **star**
$\operatorname{St}(A,\mathcal U)$ is the union of all members of
$\mathcal U$ meeting $A$.

A space $X$ is **strongly star-Lindelöf** if every open cover $\mathcal U$ of $X$
admits a countable set $A\subseteq X$ with
$\operatorname{St}(A,\mathcal U)=X$.

## Conventions

Many authors call this property *star-Lindelöf*. Here
[star-Lindelöf](star-lindelof.md) means the weaker condition with a countable
subfamily of the cover.

## Motivation

A countable dense set works for
[all open covers at once](../theorems/separable-implies-strongly-star-lindelof.md).
Allowing different sets for different covers also accommodates
[every Lindelöf space](../theorems/lindelof-implies-strongly-star-lindelof.md).
In a collectionwise Hausdorff space the selections impose
[a bound on closed discrete sets](../theorems/collectionwise-hausdorff-strongly-star-lindelof-implies-countable-extent.md).
