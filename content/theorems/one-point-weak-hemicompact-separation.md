---
name: 'Weak first countability at infinity forces hemicompactness under separation hypotheses'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.weakly-first-countable, ~arg1.normal, ~arg1.r0, arg1.hemicompact]
  - [~result.weakly-first-countable, ~arg1.countably-paracompact, ~arg1.r1, arg1.hemicompact]
  - [~result.weakly-first-countable, ~arg1.countably-paracompact, ~result.unique-sequential-limits, arg1.hemicompact]
  - [~result.weakly-first-countable, ~arg1.countably-paracompact, ~arg1.locally-relatively-compact, arg1.hemicompact]
status: lean
lean: TopologyByExample.OnePointTests.hemi_of_weak
lean_proof: >-
  ⟨fun w n r ↦ @TopologyByExample.OnePointTests.hemi_normal X t w n r,
  fun w c r ↦ @TopologyByExample.OnePointTests.hemi_preregular X t w c r,
  fun w c u ↦ @TopologyByExample.OnePointTests.hemi_unique X t w c u,
  fun w c r ↦ @TopologyByExample.OnePointTests.hemi_relative X t w c r⟩
---
## Statement

Suppose the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [weakly first countable](../properties/weakly-first-countable.md).
If $X$ is [normal](../properties/normal.md) and [$R_0$](../properties/r0.md),
then $X$ is [hemicompact](../properties/hemicompact.md).

The same conclusion holds if $X$ is
[countably paracompact](../properties/countably-paracompact.md)
and at least one of the following holds.

* $X$ is [$R_1$](../properties/r1.md).
* $X^*$ has [unique sequential limits](../properties/unique-sequential-limits.md).
* $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

By the [weak base test for hemicompactness](one-point-weak-base-hemicompact-test.md),
it suffices to prove every closed countably compact subset of $X$ compact.
The space $X^*$ is [sequential](weakly-first-countable-implies-sequential.md).

For $R_1$ spaces use the [sequential argument](one-point-r1-sequential-closed-countably-compact.md).
It also applies in the normal $R_0$ case, since then $X$ is
[completely regular](normal-r0-implies-completely-regular.md), hence $R_1$.
With unique sequential limits $X^*$ is
[strongly KC](sequential-unique-sequential-limits-implies-strongly-kc.md).
Thus every countably compact subset of $X$ is closed in the compact
space $X^*$ and therefore compact. Finally local relative compactness
gives the same closed subset test by the
[compact neighbourhood argument](one-point-relative-sequential-selection.md).
$\blacksquare$
