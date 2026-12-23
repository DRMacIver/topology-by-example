---
name: Global Swingle expansion with an Arens square summand
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SwingleArensGlobal.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SwingleArensGlobal.nontrivial}
lean:
  type: TopologyByExample.SwingleArensGlobal
  module: TopologyByExample.Spaces.SwingleProfiles
forms:
  subject: the global Swingle expansion with an Arens square summand
---
## Definition

Use the [Swingle space $W$, its point $p$, the radial graph $G$, the maximal filter $\mathcal F$ and its members $H_0\supseteq H_1\supseteq\cdots$](../swingle-power-global/index.md), taking $D$ to be the disjoint sum of the [continuum power of the discrete naturals](../naturals-continuum-power/index.md) and the [Arens square](../arens-square/index.md). Thus $Y$ consists of the graph over $W\setminus\{p\}$ together with a copy of $D$ at cone height one over $p$. The original neighbourhoods are those from the product of $W$ and the [uniform cone](../../operators/uniform-cone.md) over $D$.

The **global Swingle expansion with an Arens square summand** has underlying set $Y$. At every point its basic neighbourhoods are the sets $O\cap H$ containing that point, where $O$ is originally open and $H\in\mathcal F$. These sets form a base by closure under finite intersections.

## Description

The space is [biconnected](biconnected.md) and [has no dispersion point](has-dispersion-point.md). It is [Hausdorff](t2.md) and [fails the Urysohn separation axiom](urysohn.md). The global refinement makes it [countably metacompact](countably-metacompact.md).
