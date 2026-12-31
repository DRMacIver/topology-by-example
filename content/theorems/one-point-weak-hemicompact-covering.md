---
name: 'Covering conditions that turn weak bases at infinity into hemicompactness'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.weakly-first-countable, ~arg1.countably-paracompact, ~arg1.submetacompact, arg1.hemicompact]
  - [~result.weakly-first-countable, ~arg1.countably-paracompact, ~arg1.meta-lindelof, arg1.hemicompact]
  - [~result.weakly-first-countable, ~arg1.countably-paracompact, ~arg1.sigma-discrete, arg1.hemicompact]
  - [~result.weakly-first-countable, ~arg1.countably-paracompact, ~arg1.delta-set-space, arg1.hemicompact]
  - [~result.weakly-first-countable, ~arg1.countably-paracompact, ~arg1.gdelta-diagonal, arg1.hemicompact]
  - [~result.weakly-first-countable, ~arg1.countably-paracompact, ~arg1.nodec, arg1.hemicompact]
status: lean
lean: TopologyByExample.OnePointTests.hemi_of_weak
lean_proof: >-
  ⟨fun w c s ↦ @TopologyByExample.OnePointTests.hemi_submeta X t w c s,
  fun w c m ↦ @TopologyByExample.OnePointTests.hemi_meta X t w c m,
  fun w c s ↦ @TopologyByExample.OnePointTests.hemi_sigma_discrete X t w c s,
  fun w c d ↦ @TopologyByExample.OnePointTests.hemi_delta X t w c d,
  fun w c g ↦ @TopologyByExample.OnePointTests.hemi_diagonal X t w c g,
  fun w c n ↦ @TopologyByExample.OnePointTests.hemi_nodec X t w c n⟩
---
## Statement

Suppose $X$ is [countably paracompact](../properties/countably-paracompact.md)
and the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ is [weakly first countable](../properties/weakly-first-countable.md).
Then $X$ is [hemicompact](../properties/hemicompact.md)
if it is [submetacompact](../properties/submetacompact.md),
[meta-Lindelöf](../properties/meta-lindelof.md),
[$\sigma$-discrete](../properties/sigma-discrete.md),
a [$\Delta$-space](../properties/delta-set-space.md) or
[nodec](../properties/nodec.md), or if it has a
[$G_\delta$-diagonal](../properties/gdelta-diagonal.md).

## Proof

A closed countably compact subspace inherits the stated property and is
therefore compact. This follows for
[submetacompact spaces](one-point-submetacompact-selection.md)
and [meta-Lindelöf spaces](one-point-meta-lindelof-selection.md)
by restricting refinements to the closed subspace. The remaining four
properties are hereditary, so we can use the compactness results for
[$\sigma$-discrete spaces](countably-compact-sigma-discrete-imply-compact.md),
[$\Delta$-spaces](countably-compact-delta-set-space-imply-compact.md),
[nodec spaces](nodec-countably-compact-imply-compact.md)
and [spaces with a $G_\delta$-diagonal](countably-compact-gdelta-diagonal-implies-compact.md).
Now apply the [weak base test for hemicompactness](one-point-weak-base-hemicompact-test.md).
$\blacksquare$
