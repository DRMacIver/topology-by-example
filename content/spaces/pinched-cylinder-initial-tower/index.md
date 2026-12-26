---
name: Pinched cylinder over a non-Lindelöf normal locally compact space with an isolated point
aliases: [pinched cylinder over the initial Franklin–Rajagopalan space]
family: pinched-cylinders
hypothesis: [zero-dimensional, isolated-point, dense, uncountable, totally-separated, first-countable, normal, countably-paracompact, not-perfectly-normal, not-locally-connected, weakly-locally-compact, not-lindelof]
hypothesis_phrase: '$d$ has dense range in an uncountable, zero-dimensional, totally separated, first countable, normal, countably paracompact, weakly locally compact space $X$, where $X$ has an isolated point and is neither perfectly normal nor locally connected nor Lindelöf'
order: 4
witness: {X: TopologyByExample.FranklinRajagopalanInitial, d: TopologyByExample.FranklinRajagopalanInitial.natPoint}
witness_proofs:
  isolated-point: '⟨TopologyByExample.FranklinRajagopalanInitial.natPoint 0, TopologyByExample.FranklinRajagopalanInitial.isOpen_of_forall_eq_natPoint (fun _ h ↦ ⟨0, h⟩)⟩'
  dense: TopologyByExample.PinchedCylinder.denseRange_natPoint
  uncountable: TopologyByExample.PinchedCylinder.uncountable_initial
  not-perfectly-normal: TopologyByExample.FranklinRajagopalanInitial.not_perfectlyNormalSpace
  not-locally-connected: TopologyByExample.PinchedCylinder.not_locallyConnectedSpace_initial
  not-lindelof: TopologyByExample.FranklinRajagopalanInitial.not_lindelofSpace
example: 'the initial part of the Franklin–Rajagopalan space with its sequence of natural points'
example_name: the pinched cylinder over the initial Franklin–Rajagopalan space
construction: base
lean:
  module: TopologyByExample.Spaces.PinchedCylinderExamples
references:
  - source: bardyla-nyikos-zdomskyy-2025
    locator: 'p. 1 of the preprint'
    note: 'background on the Franklin–Rajagopalan example under $\mathfrak t=\aleph_1$'
forms:
  subject: a pinched cylinder over a non-Lindelöf normal locally compact space with an isolated point
---
## Definition

Let $X$ be an uncountable, zero-dimensional, totally separated, first countable, normal, countably paracompact, weakly locally compact Hausdorff space with an isolated point. Suppose $X$ is neither perfectly normal nor Lindelöf. Take the [pinched cylinder](../../families/pinched-cylinders/index.md) for a dense sequence $d$ in $X$. The space $X$ cannot be locally connected, since then it would be [discrete](../../theorems/locally-connected-totally-disconnected-implies-discrete.md) and the range of $d$ would exhaust it.

For example, let $X$ be the [initial part of the Franklin–Rajagopalan space](../franklin-rajagopalan-initial/index.md), consisting of the natural points and the countable ordinal indices. Take $d_n$ to be the natural point $n$. The natural points are [isolated and dense in the whole space](../franklin-rajagopalan-space/results/naturals-open-dense-discrete.md), so they remain isolated and dense in this subspace. The initial part is [Hausdorff](../franklin-rajagopalan-initial/t2.md) and [zero-dimensional](../franklin-rajagopalan-initial/zero-dimensional.md), hence totally separated. It is [first countable](../franklin-rajagopalan-initial/first-countable.md), [weakly locally compact](../franklin-rajagopalan-initial/weakly-locally-compact.md), [normal](../franklin-rajagopalan-initial/normal.md) and [countably paracompact](../franklin-rajagopalan-initial/countably-paracompact.md). It contains a [closed copy of $\omega_1$](../franklin-rajagopalan-initial/results/indices-closed-copy-of-omega-one.md), so it is uncountable, [not Lindelöf](../franklin-rajagopalan-initial/lindelof.md) and [not perfectly normal](../franklin-rajagopalan-initial/perfectly-normal.md).

## Description

The pinched cylinder is [connected](../../families/pinched-cylinders/values/connected.md), [separable](../../families/pinched-cylinders/values/separable.md), [first countable](../../families/pinched-cylinders/values/first-countable.md), [Hausdorff](../../families/pinched-cylinders/values/t2.md) and [weakly locally compact](../../families/pinched-cylinders/values/weakly-locally-compact.md). It is [regular](../../families/pinched-cylinders/values/regular.md) and [normal](../../families/pinched-cylinders/values/normal.md). The [closed level at $-1$](../../families/pinched-cylinders/results/levels.md) shows that the space is [not Lindelöf](../../families/pinched-cylinders/values/not-lindelof.md), [not $\sigma$-compact](../../families/pinched-cylinders/values/not-sigma-compact.md) and [not perfectly normal](../../families/pinched-cylinders/values/not-perfectly-normal.md). The product below zero even rules out [complete normality](../../families/pinched-cylinders/values/not-completely-normal.md).

It is [countable-dimensional](../../families/pinched-cylinders/values/countable-dimensional.md). There are [cut points](../../families/pinched-cylinders/values/has-cut-point.md), yet [deleting a point on an unmarked line](../../families/pinched-cylinders/values/cut-point-space.md) preserves connectedness.
