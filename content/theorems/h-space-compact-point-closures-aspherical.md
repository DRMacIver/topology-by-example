---
name: 'Asphericity of H-spaces in dimension at most one with compact point closures and nonzero first homology'
kind: implication
hypotheses: [compact-point-closures, dim-at-most-one, path-connected, h-space, semilocally-contractible, finitely-generated-fundamental-group, '~trivial-first-homology']
conclusion: aspherical
status: lean
lean: TopologyByExample.CompactPointClosures.aspherical_hSpace
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md) with
[compact point closures](../properties/compact-point-closures.md)
and [dimension at most one](../properties/dim-at-most-one.md).
Suppose that its [fundamental groups are finitely generated](../properties/finitely-generated-fundamental-group.md)
and its [first integral homology](../properties/trivial-first-homology.md) is nonzero.
Then $X$ is [aspherical](../properties/aspherical.md).

## Proof

Semilocal contractibility gives
[local homotopy of parallel paths](semilocally-contractible-local-path-homotopy.md).
With the dimension bound and compact point closures this yields
[partial lifts](order-two-partial-lifts-compact-point-closures.md).
Under the hypotheses on the fundamental group and first homology,
the [higher integral homology vanishes](h-space-compact-point-closures-higher-homology.md).
The [homology criterion for H-spaces](partial-lifts-h-space-aspherical.md)
therefore gives asphericity. $\blacksquare$
