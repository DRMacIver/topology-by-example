---
name: 'Open Cantor patch subspace with $\mathfrak c$ isolated twin pairs'
family: isolated-twin-deletions
hypothesis: [selective, open-region, many-isolated, large-sample, continuum]
hypothesis_phrase: '$K$ is selective, is open, and has $\mathfrak c$ isolated points and a discrete set of size $\mathfrak c$ inside a separable subspace, with $|A|$ equal to $\mathfrak c$'
order: 3
witness:
  D: 'TopologyByExample.IsolatedTwins.before TopologyByExample.IsolatedTwins.full_sub'
witness_proofs:
  selective: 'TopologyByExample.IsolatedTwins.before_selective TopologyByExample.IsolatedTwins.full_sub'
  open-region: 'TopologyByExample.IsolatedTwins.before_open TopologyByExample.IsolatedTwins.full_sub'
  many-isolated: 'TopologyByExample.IsolatedTwins.before_many TopologyByExample.IsolatedTwins.full_sub'
  large-sample: 'TopologyByExample.IsolatedTwins.before_sample TopologyByExample.IsolatedTwins.full_sub'
  continuum: 'TopologyByExample.IsolatedTwins.reserve_size'
example: 'the modified system with $A$ equal to all of the reserved codes'
construction: base
lean:
  module: TopologyByExample.Spaces.IsolatedTwinResults
forms:
  subject: 'an open Cantor patch subspace with $\mathfrak c$ isolated twin pairs'
---
## Definition

Take a selective [space of Cantor patches with isolated twins](../../families/isolated-twin-deletions/index.md)
open in its ambient patch system.
Take $|A|$ equal to $\mathfrak c$ and require $\mathfrak c$ isolated
points in $K$ and a discrete set of size $\mathfrak c$ in some
separable subspace of $K$.

For example, in the [modified system](../../families/isolated-twin-deletions/results/open-construction.md)
take $A$ to be all of the reserved codes.

## Description

The [compact open base](../../families/isolated-twin-deletions/values/compact-open-basis.md)
gives [local compactness](../../families/isolated-twin-deletions/values/locally-compact.md).
The space has [countable extent](../../families/isolated-twin-deletions/values/countable-extent.md),
while its [square does not](../../families/isolated-twin-deletions/results/square-extent.md).
The [zero-set diagonal](../../families/isolated-twin-deletions/results/zero-set.md)
coexists with [failure of submetrizability](../../families/isolated-twin-deletions/values/not-submetrizable.md).
The least infinite size of a family of continuous
[binary tests separating its points](../../families/isolated-twin-deletions/results/binary.md)
is $\mathfrak c$.
