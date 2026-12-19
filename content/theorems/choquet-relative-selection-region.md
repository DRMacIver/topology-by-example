---
name: Relatively open regions in the closure of cover selections
kind: general
concerns:
  properties: [strongly-choquet, menger, rothberger]
status: lean
lean: TopologyByExample.SatE.exists_relative_dense_of_choquet
---
## Statement

Let $A$ be a nonempty subset of a
[strongly Choquet](../properties/strongly-choquet.md) space $X$.
If $X$ is [Menger](../properties/menger.md), some nonempty relatively
open part of $A$ lies in the closure in $X$ of the union of a finite
selection from each open cover of $X$.

If $X$ is [Rothberger](../properties/rothberger.md), one can take the
part so that a single member of each cover suffices.

## Proof

The [open region argument](choquet-open-selection-region.md) works
with the additional requirement that every marked point lie in $A$.
Indeed, suppose the conclusion fails. Initially let $V=X$ and thereafter
let $V$ be the last response in the strong Choquet game. Thus $V$ always
meets $A$. Choose a cover for which $V\cap A$ lies in no closure of a
permitted selection's union. As before take a countable subcover,
replacing it by the increasing cover of finite initial unions when
finite selections are allowed.

For a chosen member $U$ play $V\setminus\overline U$ with a point
of $A$ in it marked. By [adaptive selection](adaptive-open-cover-selection.md)
there is a play in which the chosen members cover $X$. A winning
Choquet strategy leaves a point of $X$ in every marked open set,
contradicting this cover. The point need not belong to $A$.
$\blacksquare$
