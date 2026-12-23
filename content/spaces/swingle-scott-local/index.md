---
name: Local Swingle expansion with a modified Arens square summand
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SwingleScottLocal.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SwingleScottLocal.nontrivial}
lean:
  type: TopologyByExample.SwingleScottLocal
  module: TopologyByExample.Spaces.SwingleProfiles
forms:
  subject: the local Swingle expansion with a modified Arens square summand
---
## Definition

Use the [Swingle space $W$, its point $p$, the radial graph $G$, the maximal filter $\mathcal F$ and its members $H_0\supseteq H_1\supseteq\cdots$](../swingle-power-global/index.md), taking $D$ to be the disjoint sum of the [continuum power of the discrete naturals](../naturals-continuum-power/index.md) and [Scott’s modified Arens square](../scott-arens-square/index.md). Thus $Y$ consists of the graph over $W\setminus\{p\}$ together with a copy of $D$ at cone height one over $p$. The original neighbourhoods are those from the product of $W$ and the [uniform cone](../../operators/uniform-cone.md) over $D$.

The **local Swingle expansion with a modified Arens square summand** has underlying set $Y$. At each graph point the basic neighbourhoods are the sets $O\cap H$ containing it, where $O$ is originally open in $G$ and $H\in\mathcal F$. At each fibre point use all its original open neighbourhoods. These local bases define a topology because $G$ is originally open and $\mathcal F$ is closed under finite intersections.

## Description

The space is [biconnected](biconnected.md) and [has no dispersion point](has-dispersion-point.md). It is [Urysohn](urysohn.md), [fails functional Hausdorff separation](functionally-hausdorff.md), and [fails regularity](regular.md). The closed fibre forces [failure of countable metacompactness](countably-metacompact.md).
