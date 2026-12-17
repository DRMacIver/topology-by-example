---
name: Ultrafilter-attached doubled product of Rudin’s Dowker space and the rationals
aliases: []
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
  - condition: nontrivial
    status: lean
    lean: instance
lean:
  type: TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRudinRationals
  module: TopologyByExample.Spaces.T1NonLocallyConnectedBiconnected
forms:
  subject: the ultrafilter-attached doubled product of Rudin’s Dowker space and the rationals
references:
  - source: rudin-1971-dowker
    locator: §I–III, pp. 179–184
    note: source for Rudin's Dowker space used in the product factor
---
## Definition

Fix a free ultrafilter $\mathcal{F}$ on $\mathbb{N}$. Let $R$ be [Rudin’s Dowker space](../rudin-dowker-space/index.md), let $\mathbb{Q}$ carry the Euclidean topology, and set $U = R \times \mathbb{Q}$ with the product topology. The **ultrafilter-attached doubled product of Rudin’s Dowker space and the rationals** is the disjoint union
$$X = \mathbb{N} \sqcup (U \times \{0\}) \sqcup (U \times \{1\}),$$
where a subset $O \subseteq X$ is open if and only if:
1. $O \cap \mathbb{N}$ is either empty or belongs to $\mathcal{F}$;
2. $\{u \in U : (u, 0) \in O\}$ is open in $U$; and
3. for every $u \in U$ with $(u, 1) \in O$, we have $O \cap \mathbb{N} \in \mathcal{F}$ and there exists an open neighbourhood $W$ of $u$ in $U$ such that $(v, 0) \in O$ for all $v \in W \setminus \{u\}$.

This defines a topology on $X$: $\mathbb{N}$ embeds as an open subspace carrying the [free ultrafilter topology](../free-ultrafilter-topology/index.md), the first copy $U \times \{0\}$ embeds as an open subspace homeomorphic to $U$, and every open neighbourhood of $(u, 1)$ meets $\mathbb{N}$ in a member of $\mathcal{F}$ and contains a punctured neighbourhood of $(u, 0)$ in $U \times \{0\}$.

## Description

The ultrafilter-attached doubled product of Rudin’s Dowker space and the rationals is [$T_1$](t1.md), [not Hausdorff](t2.md), [not locally connected](locally-connected.md), [biconnected](biconnected.md), [dispersion-free](has-dispersion-point.md), [strongly connected](strongly-connected.md), and [not countably metacompact](countably-metacompact.md).

Because it is strongly connected, it is [connected](../../theorems/strongly-connected-implies-connected.md). Being $T_1$ and biconnected, it is [totally path disconnected](../../theorems/t1-biconnected-implies-totally-path-disconnected.md), and since it is nontrivial it is not path connected. Because it is $T_1$ and not Hausdorff, it fails every stronger separation axiom and is not metrizable.
