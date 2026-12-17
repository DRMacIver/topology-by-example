---
name: Ultrafilter-attached doubled rationals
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
  type: TopologyByExample.T1NonLocallyConnectedBiconnected.UltrafilterDoubledRationals
  module: TopologyByExample.Spaces.T1NonLocallyConnectedBiconnected
forms:
  subject: the ultrafilter-attached doubled rationals
---
## Definition

Fix a free ultrafilter $\mathcal{F}$ on $\mathbb{N}$. Let $\mathbb{Q}$ carry the Euclidean topology. The **ultrafilter-attached doubled rationals** is the disjoint union
$$X = \mathbb{N} \sqcup (\mathbb{Q} \times \{0\}) \sqcup (\mathbb{Q} \times \{1\}),$$
where a subset $O \subseteq X$ is open if and only if:
1. $O \cap \mathbb{N}$ is either empty or belongs to $\mathcal{F}$;
2. $\{q \in \mathbb{Q} : (q, 0) \in O\}$ is open in $\mathbb{Q}$; and
3. for every $q \in \mathbb{Q}$ with $(q, 1) \in O$, we have $O \cap \mathbb{N} \in \mathcal{F}$ and there exists an open neighbourhood $W$ of $q$ in $\mathbb{Q}$ such that $(r, 0) \in O$ for all $r \in W \setminus \{q\}$.

This defines a topology on $X$: $\mathbb{N}$ embeds as an open subspace carrying the [free ultrafilter topology](../free-ultrafilter-topology/index.md), the first copy $\mathbb{Q} \times \{0\}$ embeds as an open subspace homeomorphic to [the rationals](../rationals/index.md), and every open neighbourhood of $(q, 1)$ meets $\mathbb{N}$ in a member of $\mathcal{F}$ and contains a punctured Euclidean neighbourhood of $(q, 0)$ in $\mathbb{Q} \times \{0\}$.

## Description

The ultrafilter-attached doubled rationals is [$T_1$](t1.md), [not Hausdorff](t2.md), [not locally connected](locally-connected.md), [biconnected](biconnected.md), [dispersion-free](has-dispersion-point.md), [strongly connected](strongly-connected.md), and [countably metacompact](countably-metacompact.md).

Because it is strongly connected, it is [connected](../../theorems/strongly-connected-implies-connected.md). Being $T_1$ and biconnected, it is [totally path disconnected](../../theorems/t1-biconnected-implies-totally-path-disconnected.md), and since it is nontrivial it is not path connected. Because it is $T_1$ and not Hausdorff, it fails every stronger separation axiom and is not metrizable.
