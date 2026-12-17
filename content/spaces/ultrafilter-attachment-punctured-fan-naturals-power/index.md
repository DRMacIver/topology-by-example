---
name: Ultrafilter attachment to the punctured Knaster–Kuratowski fan and a power of the naturals
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.UltrafilterCap.fanPower
  module: TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
forms:
  subject: the ultrafilter attachment to the punctured Knaster–Kuratowski fan and a power of the naturals
---
## Definition

Let $P$ be the [punctured Knaster–Kuratowski fan](../punctured-knaster-kuratowski-fan/index.md) in leg coordinates $(c,y)$, where $0\leq y<1/2$. Put $H=\{(c,y)\in P:y\geq1/4\}$. Let $R$ be the [continuum power of the discrete naturals](../naturals-continuum-power/index.md). Form the topological sum $D=P\sqcup R$ and put $K=H\cup R$.

Fix a free ultrafilter $F$ on $A=\mathbb N$. On $X=A\sqcup D$, a set $U$ is open when $U\cap D$ is open in $D$ and, whenever $U$ meets $A\cup K$, its trace $U\cap A$ belongs to $F$.

## Description

The space is [biconnected](biconnected.md) and has [no dispersion point](has-dispersion-point.md). Its natural-number points prevent [Hausdorff separation](t2.md). A truncated height function gives a [nonconstant continuous real function](strongly-connected.md). The closed subspace $R$ prevents [countable metacompactness](countably-metacompact.md).
