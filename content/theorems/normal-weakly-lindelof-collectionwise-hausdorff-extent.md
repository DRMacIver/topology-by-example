---
name: Countable extent from normality and disjoint open neighbourhoods
kind: implication
hypotheses: [normal, weakly-lindelof, collectionwise-hausdorff]
conclusion: countable-extent
status: lean
lean: TopologyByExample.WeaklyLindelofSpace.countableExtent_of_normal
---
## Statement

Every [normal](../properties/normal.md),
[weakly Lindelöf](../properties/weakly-lindelof.md),
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space has [countable extent](../properties/countable-extent.md).

## Proof

Let $D$ be closed and discrete. Choose pairwise disjoint open sets
$U_d$ with $d\in U_d$ for $d\in D$. By normality there are disjoint
open sets $V,W$ containing $D$ and $X\setminus\bigcup_{d\in D}U_d$,
respectively.

The sets $U_d$ together with $W$ cover $X$. Choose a countable
subfamily with dense union. For each $d\in D$ the nonempty open set
$V\cap U_d$ must meet a selected member, and the only possibility
is $U_d$. Hence $D$ is countable. $\blacksquare$
