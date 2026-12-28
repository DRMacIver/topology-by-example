---
name: Closed discrete complements on a diagonal set
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CoDiscreteCodes.Space
  module: TopologyByExample.Spaces.CoDiscreteObstructions
forms:
  subject: the space of closed discrete complements on a diagonal set
---
## Definition

Let $B=\mathbb N^{\mathbb N}$ be [Baire space](../baire-space/index.md)
and fix a countable base $(U_n)$ of $B^2$. For $x\in B$ put
$$
C_x=B^2\setminus\bigcup_{x(n)=1}U_n,\qquad
Y=\{x\in B:(p,x)\notin C_x\text{ for every }p\in B\}.
$$

Call $D\subseteq Y$ **thin** if each point of $Y$ has an ordinary
neighbourhood in $B$ meeting $D$ in only finitely many points.
Equivalently, $D$ is closed and discrete in the ordinary subspace
topology of $Y$, since finitely many other points can be removed
from a neighbourhood.

Take $X$ to be the set $Y$ with the empty set and all complements
of thin sets as its open sets. Thin sets are closed under taking
subsets and finite unions, so this gives a topology.

## Description

The space is [nodec](nodec.md) and has a
[countable network](countable-network.md). Consequently it is a
[Lindelöf Σ-space](../../theorems/countable-network-implies-lindelof-sigma.md)
with [Lindelöf deleted square](../../theorems/countable-network-implies-lindelof-deleted-square.md).
It is neither [K-analytic](k-analytic.md) nor
[σ-relatively compact](sigma-relatively-compact.md).
