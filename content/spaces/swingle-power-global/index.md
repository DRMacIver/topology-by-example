---
name: Global Swingle expansion with a power fibre
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SwinglePowerGlobal.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SwinglePowerGlobal.nontrivial}
lean:
  type: TopologyByExample.SwinglePowerGlobal
  module: TopologyByExample.Spaces.SwingleProfiles
forms:
  subject: the global Swingle expansion with a power fibre
---
## Definition

Fix a planar copy $K$ of the [bucket-handle continuum](../bucket-handle/index.md). A *composant* of a point is the union of all proper compact connected subsets of $K$ containing it. To form Swingle's space $W$, begin with a countable dense set in $K$. For each closed connected planar set missing this seed whose removal disconnects $K$, add a point in its intersection with $K$, choosing these points in distinct composants. Such choices are possible: there are at most continuum many closed planar sets, the bucket-handle has continuum many composants, and each [dense connected composant](../../theorems/composants-dense.md) must meet a set separating $K$. Give $W$ the restriction $d$ of the maximum metric on the plane and choose $p\in W$.

Write $D$ for the fibre space, here the [continuum power of the discrete naturals](../naturals-continuum-power/index.md). In the [uniform cone](../../operators/uniform-cone.md) over $D$, choose a curve $c$ on the positive real axis as follows. Take a sequence in $D$ with dense range and repeat each entry infinitely often. On $[1/(n+2),1/(n+1)]$ the curve travels up the spine indexed by the $n$-th entry and back, varying the height linearly from zero at each endpoint to one at the midpoint. For radii above one it stays at the cone tip. In the product of $W$ with the cone take the graph
$$
G=\{(x,c(d(x,p))): x\in W\setminus\{p\}\}
$$
and adjoin all points $(p,(z,1))$ with $z\in D$. Call this subspace $Y$ and its product subspace topology the original topology.

Choose a filter $\mathcal F$ maximal among filters of originally dense subsets of $Y$, together with a decreasing sequence $H_0\supseteq H_1\supseteq\cdots$ of its members contained in $G$. Require that $H_0$ is countable, that $\bigcap_n H_n=\emptyset$ and that $Y\setminus H_1$ is originally dense.

To see that such choices exist, first choose disjoint countable dense subsets $E_0,E_1,\ldots$ of $G$. Fix a countable base of nonempty open sets in $G$, and enumerate the countably many pairs $(U,n)$ with $U$ in the base and $n\in\mathbb N$. For each pair in turn select a point of $U$ not selected before, and put it in $E_n$. Each such $U$ is infinite because $G$ is homeomorphic to the puncture of the nontrivial connected metric space $W$. The graph is dense in $Y$: arbitrarily small radii attain the top of every spine in the repeated dense sequence, and $d(W,p)$ contains an interval about zero relative to $[0,\infty)$. Hence the tails $H_n=\bigcup_{k\ge n}E_k$ are countable and dense in $Y$, their intersection is empty, and $E_0$ is a dense subset of $Y\setminus H_1$. By Zorn's lemma their filter extends to a maximal filter of dense sets, since the union of a chain of such filters again has this property.

The **global Swingle expansion with a power fibre** has underlying set $Y$ and the base of all $O\cap H$ where $O$ is originally open and $H\in\mathcal F$. Finite intersections again have this form.

## Description

The space is [biconnected](biconnected.md) and [has no dispersion point](has-dispersion-point.md). It is [functionally Hausdorff](functionally-hausdorff.md) and [fails regularity](regular.md). The global refinement makes it [countably metacompact](countably-metacompact.md).
