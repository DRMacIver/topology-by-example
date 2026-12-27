---
name: 'Open Cantor patch subspace with $\aleph_0$ isolated twin pairs'
family: isolated-twin-deletions
hypothesis: [selective, open-region, many-isolated, large-sample, countable]
hypothesis_phrase: '$K$ is selective, is open, and has $\mathfrak c$ isolated points and a discrete set of size $\mathfrak c$ inside a separable subspace, with $|A|$ equal to $\aleph_0$'
order: 1
witness:
  D: 'TopologyByExample.IsolatedTwins.before TopologyByExample.IsolatedTwins.countable_sub'
witness_proofs:
  selective: 'TopologyByExample.IsolatedTwins.before_selective TopologyByExample.IsolatedTwins.countable_sub'
  open-region: 'TopologyByExample.IsolatedTwins.before_open TopologyByExample.IsolatedTwins.countable_sub'
  many-isolated: 'TopologyByExample.IsolatedTwins.before_many TopologyByExample.IsolatedTwins.countable_sub'
  large-sample: 'TopologyByExample.IsolatedTwins.before_sample TopologyByExample.IsolatedTwins.countable_sub'
  countable: 'TopologyByExample.IsolatedTwins.countable_size'
example: 'the modified system with $A$ equal to a countably infinite subset of the reserved codes'
construction: base
lean:
  module: TopologyByExample.Spaces.IsolatedTwinResults
forms:
  subject: 'an open Cantor patch subspace with $\aleph_0$ isolated twin pairs'
---
## Definition

Take a selective [space of Cantor patches with isolated twins](../../families/isolated-twin-deletions/index.md)
open in its ambient patch system.
Take $|A|$ equal to $\aleph_0$ and require $\mathfrak c$ isolated
points in $K$ and a discrete set of size $\mathfrak c$ in some
separable subspace of $K$.

For example, in the [modified system](../../families/isolated-twin-deletions/results/open-construction.md)
take $A$ to be a countably infinite subset of the reserved codes.

## Description

The [compact open base](../../families/isolated-twin-deletions/values/compact-open-basis.md)
gives [local compactness](../../families/isolated-twin-deletions/values/locally-compact.md).
The [separable metrizable compression](../../families/isolated-twin-deletions/values/separable-compression.md)
can be obtained by appending one bit for each upper point to
the binary code.
The space is [ultranormal](../../families/isolated-twin-deletions/values/ultranormal.md)
and [countably paracompact](../../families/isolated-twin-deletions/values/countably-paracompact.md).
