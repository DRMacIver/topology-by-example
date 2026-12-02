---
name: Solomon’s scattered space
aliases: []
cross_ids: {pi-base: S000180}
construction: base
lean:
  type: TopologyByExample.SolomonScattered
  module: TopologyByExample.Spaces.SolomonScattered
conditions:
- {condition: nonempty, status: lean, lean: instance}
- {condition: nontrivial, status: lean, lean: instance}
forms: {subject: Solomon’s scattered space}
references:
- {source: solomon-1976-scattered, locator: "construction and Claims 1–3, pp. 239–240"}
---
## Definition

Let $I=(0,1)$. For $r\in I$, put $i_r=\min(r,1-r)$ and choose a maximal
almost-disjoint family $\mathcal F_r$ of ranges of strictly increasing
sequences in $(r-i_r,r)$ converging to $r$. For $s\in\mathcal F_r$ write
$s^*=\{2r-x:x\in s\}$.

Take a discrete copy of $I$, a point $p_{r,s}$ for each such pair $(r,s)$,
and one additional point $o$. A basic neighbourhood of $p_{r,s}$ is
$\{p_{r,s}\}$ together with a cofinite subset of $s\cup s^*$ in the
discrete copy of $I$.

Define $f(x)=x$ on that copy and $f(p_{r,s})=r$. The basic neighbourhoods
of $o$ are $\{o\}\cup f^{-1}((t,1))$, for $0<t<1$, where the preimage
includes both the discrete points and the points $p_{r,s}$.

## Description

The space is [scattered](scattered.md), [completely regular](completely-regular.md)
and [totally separated](totally-separated.md). Nevertheless, the apex has no
[clopen neighbourhood basis](zero-dimensional.md). The middle fibres also
prevent [normality](normal.md) and [countable metacompactness](countably-metacompact.md).
