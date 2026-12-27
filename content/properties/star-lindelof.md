---
name: Star-Lindelöf
role: secondary
counted: false
lean: (TopologyByExample.StarCover.StarLindelof X)
lean_invariant: TopologyByExample.StarCover.StarLindelof.invariant
forms:
  adjective: star-Lindelöf
  predicate: is star-Lindelöf
  negation: is not star-Lindelöf
  plural: are star-Lindelöf
  plural_negation: are not star-Lindelöf
---
## Definition

For a cover $\mathcal U$ of $X$ and $A\subseteq X$, the **star**
$\operatorname{St}(A,\mathcal U)$ is the union of all members of
$\mathcal U$ meeting $A$.

A space $X$ is **star-Lindelöf** if every open cover $\mathcal U$ of $X$
admits a countable subfamily $\mathcal V\subseteq\mathcal U$ with
$\operatorname{St}(\bigcup\mathcal V,\mathcal U)=X$.

## Motivation

Two familiar ways to obtain a countable selection are to ask for
[a dense union](../theorems/weakly-lindelof-implies-star-lindelof.md)
or to find [countably many points with full star](../theorems/strongly-star-lindelof-implies-star-lindelof.md)
and select one cover member through each.
