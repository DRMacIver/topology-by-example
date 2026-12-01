---
name: A closed discrete remainder with countable complement gives countable metacompactness
kind: general
status: lean
lean: TopologyByExample.countablyMetacompactSpace_of_closed_discrete_countable_compl
concerns:
  properties: [countably-metacompact, t1]
---
## Statement

A T₁ space with a closed discrete subset whose complement is countable is
countably metacompact.

## Proof

Let $D$ be the closed discrete subset. For every subset $A$ of the space,
$A\cap D$ is closed, since every subset of $D$ is closed. The remaining part
$A\setminus D$ is countable, hence is a countable union of closed singletons.
Thus every subset is a countable union of closed sets. In particular every
closed set is a countable intersection of open sets, by taking complements.
Apply the [countable metacompactness criterion](closed-gdelta-implies-countably-metacompact.md).
$\blacksquare$
