---
name: Pinched cylinder over a countable metrizable space without isolated points
aliases: ['pinched cylinder over $\mathbb Q$']
family: pinched-cylinders
hypothesis: [zero-dimensional, countably-paracompact, nowhere-locally-compact, no-isolated-points, enumeration, totally-disconnected, second-countable, perfectly-normal, not-locally-connected, not-weakly-locally-compact, sigma-compact]
hypothesis_phrase: '$d$ enumerates a totally disconnected, second countable, perfectly normal, $\sigma$-compact, nowhere locally compact space $X$ without isolated points'
order: 2
witness: {X: 'ℚ', d: TopologyByExample.PinchedCylinder.rationals}
witness_proofs:
  nowhere-locally-compact: '⟨fun _ h ↦ Rat.interior_compact_eq_empty h⟩'
  enumeration: TopologyByExample.PinchedCylinder.surjective_rationals
  not-locally-connected: TopologyByExample.PinchedCylinder.not_locallyConnectedSpace_rat
  not-weakly-locally-compact: TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
  sigma-compact: TopologyByExample.sigmaCompactSpace_of_countable
example: 'an enumeration of the rational numbers $\mathbb Q$'
example_name: 'the pinched cylinder over $\mathbb Q$'
construction: base
lean:
  module: TopologyByExample.Spaces.PinchedCylinderExamples
forms:
  subject: a pinched cylinder over a countable metrizable space without isolated points
---
## Definition

Take the [pinched cylinder](../../families/pinched-cylinders/index.md) over a countable totally disconnected, second countable, perfectly normal space $X$ without isolated points in which every compact subset has empty interior. Let $d$ enumerate $X$.

Since $X$ is regular, Hausdorff and second countable, it is [metrizable](../../theorems/regular-t2-second-countable-implies-metrizable.md). For example, take the [rational numbers](../rationals/index.md) in any enumeration. Every compact subset of $\mathbb Q$ has empty interior, since an interval around any of its points would contain rational sequences tending to an irrational limit. The rationals have [no isolated points](../rationals/has-isolated-point.md).

The space $X$ is nonempty and has no isolated points, so it is not discrete. Since a [locally connected totally disconnected space is discrete](../../theorems/locally-connected-totally-disconnected-implies-discrete.md), $X$ is not locally connected. It is not weakly locally compact either, since a compact neighbourhood of a point would have nonempty interior. It is $\sigma$-compact, being a countable union of one-point sets.

The base is [zero-dimensional](../../theorems/countable-completely-regular-implies-zero-dimensional.md) and [paracompact](../../theorems/metrizable-implies-paracompact.md), hence [countably paracompact](../../theorems/paracompact-implies-countably-paracompact.md).

## Description

The marked lines exhaust the space, making it [path connected](../../families/pinched-cylinders/values/path-connected.md). Below height zero the product topology prevents both [local connectedness](../../families/pinched-cylinders/values/not-locally-connected.md) and [weak local compactness](../../families/pinched-cylinders/values/not-weakly-locally-compact.md). The space is [perfectly normal](../../families/pinched-cylinders/values/perfectly-normal.md) and [$\sigma$-compact](../../families/pinched-cylinders/values/sigma-compact.md).

The quotient is [nowhere locally compact](../../families/pinched-cylinders/values/nowhere-locally-compact.md) and has [no cut points](../../families/pinched-cylinders/values/no-cut-point.md).

The pinched cylinder has [covering dimension at most one](../../families/pinched-cylinders/values/dim-at-most-one.md).
