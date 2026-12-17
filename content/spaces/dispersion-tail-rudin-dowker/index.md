---
name: Dispersion tail over Rudin’s Dowker space
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DispersionTailRudinDowker
  module: TopologyByExample.Spaces.DispersionTailRudinDowker
forms:
  subject: the dispersion tail over Rudin’s Dowker space
---
## Definition

Let $R$ be [Rudin’s Dowker space](../rudin-dowker-space/index.md). Form the underlying set
$$X = (R \times \mathbb{N}) \sqcup R \sqcup \{p\},$$
writing $(r, n)$ for points of $R \times \mathbb{N}$, $\ell(r)$ for points of the copy of $R$, and $p$ for the adjoined apex. A subset $U \subseteq X$ is open if and only if:

1. for every $r \in R$ with $\ell(r) \in U$, there exist an open neighbourhood $V \subseteq R$ of $r$ and $m \in \mathbb{N}$ such that $\ell(r') \in U$ for all $r' \in V$ and $(r', k) \in U$ for all $r' \in V$ and all $k \ge m$; and
2. if $p \in U$, then $(r, n) \in U$ for all $r \in R$ and $n \in \mathbb{N}$.

This family contains $\emptyset$ and $X$, is closed under arbitrary unions, and is closed under finite intersections (intersecting the neighbourhoods $V$ and taking the maximum of the thresholds $m$), so it defines a topology on $X$: the **dispersion tail over Rudin’s Dowker space**.

## Description

The dispersion tail over Rudin’s Dowker space is [not T₁](t1.md), [strongly connected](strongly-connected.md), [has a dispersion point](has-dispersion-point.md), [has a closed point](has-closed-point.md), is [not path connected](path-connected.md), [not scattered](scattered.md), and [not countably metacompact](countably-metacompact.md).

Because it is not path connected, it is not indiscrete (since [indiscrete spaces are path connected](../../theorems/indiscrete-implies-path-connected.md)) and therefore is T₀ (since [non-T₀ spaces with a dispersion point are indiscrete](../../theorems/dispersion-point-not-t0-implies-indiscrete.md)). Because it has a dispersion point and is not path connected, it is not locally connected (since [locally connected spaces with a dispersion point are path connected](../../theorems/dispersion-point-locally-connected-implies-path-connected.md)) and not ultraconnected (since [ultraconnected spaces are path connected](../../theorems/ultraconnected-implies-path-connected.md)), hence not normal (since [normal strongly connected spaces are ultraconnected](../../theorems/normal-strongly-connected-implies-ultraconnected.md)).

Having a dispersion point implies it is biconnected (since [spaces with a dispersion point are biconnected](../../theorems/dispersion-point-implies-biconnected.md)) and connected (since [biconnected spaces are connected](../../theorems/biconnected-implies-connected.md)). Being T₀ and not T₁, it is not R₀ (since [R₀ T₀ spaces are T₁](../../theorems/r0-t0-implies-t1.md)) and therefore not regular (since [regular spaces are R₀](../../theorems/regular-implies-r0.md)), failing all separation axioms from T₁ upward as well as complete normality and perfect normality. Because it is not T₁, it is not totally path disconnected (since [totally path disconnected spaces are T₁](../../theorems/totally-path-disconnected-implies-t1.md)).
