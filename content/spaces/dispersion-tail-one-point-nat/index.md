---
name: Dispersion tail over the one-point compactification of the naturals
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DispersionTailOnePointNat
  module: TopologyByExample.Spaces.DispersionTailOnePointNat
forms:
  subject: the dispersion tail over the one-point compactification of the naturals
---
## Definition

Let $R = \mathbb{N} \cup \{\infty\}$ be the one-point compactification of the [discrete naturals](../discrete-naturals/index.md), where each $n \in \mathbb{N}$ is isolated and the open neighbourhoods of $\infty$ are the cofinite subsets containing $\infty$.

Form the underlying set
$$X = (R \times \mathbb{N}) \sqcup R \sqcup \{p\},$$
writing $(r, n)$ for points of $R \times \mathbb{N}$, $\ell(r)$ for points of the copy of $R$, and $p$ for the adjoined apex. A subset $U \subseteq X$ is open if and only if:

1. for every $r \in R$ with $\ell(r) \in U$, there exist an open neighbourhood $V \subseteq R$ of $r$ and $m \in \mathbb{N}$ such that $\ell(r') \in U$ for all $r' \in V$ and $(r', k) \in U$ for all $r' \in V$ and all $k \ge m$; and
2. if $p \in U$, then $(r, n) \in U$ for all $r \in R$ and $n \in \mathbb{N}$.

This family contains $\emptyset$ and $X$, is closed under arbitrary unions, and is closed under finite intersections (intersecting the neighbourhoods $V$ and taking the maximum of the thresholds $m$), so it defines a topology on $X$: the **dispersion tail over the one-point compactification of the naturals**.

## Description

The dispersion tail over the one-point compactification of the naturals is [strongly connected](strongly-connected.md), [has a dispersion point](has-dispersion-point.md), is [not path connected](path-connected.md), [scattered](scattered.md), and [compact](compact.md).

Because it is scattered, it is T₀ (since [scattered spaces are T₀](../../theorems/scattered-implies-t0.md)); being scattered, connected, and nontrivial, it is not T₁ (since [scattered T₁ spaces are totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md)). Because it has a dispersion point and is not path connected, it is not locally connected (since [locally connected spaces with a dispersion point are path connected](../../theorems/dispersion-point-locally-connected-implies-path-connected.md)) and not ultraconnected (since [ultraconnected spaces are path connected](../../theorems/ultraconnected-implies-path-connected.md)), hence not normal (since [normal strongly connected spaces are ultraconnected](../../theorems/normal-strongly-connected-implies-ultraconnected.md)).

Since it is compact, it is countably metacompact (as [compact spaces are countably compact](../../theorems/compact-implies-countably-compact.md), [countably compact spaces are countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md), and [countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md)), and being compact, T₀, and nonempty, it has a closed point (by [nonempty compact T₀ spaces have a closed point](../../theorems/compact-t0-nonempty-implies-has-closed-point.md)). Having a dispersion point implies it is biconnected (since [spaces with a dispersion point are biconnected](../../theorems/dispersion-point-implies-biconnected.md)) and connected (since [biconnected spaces are connected](../../theorems/biconnected-implies-connected.md)). Being T₀ and not T₁, it is not R₀ (since [R₀ T₀ spaces are T₁](../../theorems/r0-t0-implies-t1.md)) and therefore not regular (since [regular spaces are R₀](../../theorems/regular-implies-r0.md)), failing all separation axioms from T₁ upward as well as complete normality and perfect normality. Because it is not T₁, it is not totally path disconnected (since [totally path disconnected spaces are T₁](../../theorems/totally-path-disconnected-implies-t1.md)).
