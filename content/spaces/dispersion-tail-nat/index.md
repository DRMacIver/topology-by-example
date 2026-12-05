---
name: Dispersion tail over the discrete naturals
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DispersionTailNat
  module: TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
forms:
  subject: the dispersion tail over the discrete naturals
---
## Definition

Let $\mathbb{N}$ carry the discrete topology, and form the disjoint union
$$X = (\mathbb{N} \times \mathbb{N}) \sqcup \mathbb{N} \sqcup \{p\},$$
writing $(n, k)$ for points of $\mathbb{N} \times \mathbb{N}$, $\ell(n)$ for points of the second copy of $\mathbb{N}$, and $p$ for the adjoined apex. A subset $U \subseteq X$ is open if and only if:

1. for every $n \in \mathbb{N}$ with $\ell(n) \in U$, there is $m \in \mathbb{N}$ such that $(n, k) \in U$ for all $k \ge m$; and
2. if $p \in U$, then $(n, k) \in U$ for all $n, k \in \mathbb{N}$.

This family contains $\emptyset$ and $X$ and is closed under arbitrary unions and finite intersections, defining the **dispersion tail over the discrete naturals**.

## Description

The dispersion tail over the discrete naturals [has a closed point](has-closed-point.md), [has a dispersion point](has-dispersion-point.md), is [scattered](scattered.md), [not path connected](path-connected.md), [not paracompact](paracompact.md), and [countably metacompact](countably-metacompact.md).

Because it is scattered, it is T₀ (since [scattered spaces are T₀](../../theorems/scattered-implies-t0.md)); being scattered, connected, and nontrivial, it is not T₁ (since [scattered T₁ spaces are totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md)). Because it has a dispersion point and is scattered, it is biconnected, connected, and strongly connected (since [scattered biconnected spaces are strongly connected](../../theorems/biconnected-scattered-implies-strongly-connected.md)). Because it has a dispersion point and is not path connected, it is neither locally connected nor ultraconnected, hence not normal. Since it is not paracompact, it is not compact (since [compact spaces are paracompact](../../theorems/compact-implies-paracompact.md)).
