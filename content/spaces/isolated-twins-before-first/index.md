---
name: 'Open Cantor patch subspace with $\aleph_1$ isolated twin pairs'
family: isolated-twin-deletions
hypothesis: [selective, open-region, many-isolated, large-sample, first]
hypothesis_phrase: '$K$ is selective, is open, and has $\mathfrak c$ isolated points and a discrete set of size $\mathfrak c$ inside a separable subspace, with $|A|$ equal to $\aleph_1$'
order: 2
witness:
  D: 'TopologyByExample.IsolatedTwins.before TopologyByExample.IsolatedTwins.first_sub'
witness_proofs:
  selective: 'TopologyByExample.IsolatedTwins.before_selective TopologyByExample.IsolatedTwins.first_sub'
  open-region: 'TopologyByExample.IsolatedTwins.before_open TopologyByExample.IsolatedTwins.first_sub'
  many-isolated: 'TopologyByExample.IsolatedTwins.before_many TopologyByExample.IsolatedTwins.first_sub'
  large-sample: 'TopologyByExample.IsolatedTwins.before_sample TopologyByExample.IsolatedTwins.first_sub'
  first: 'TopologyByExample.IsolatedTwins.first_size'
example: 'the modified system with $A$ equal to a subset of size $\aleph_1$ of the reserved codes'
construction: base
lean:
  module: TopologyByExample.Spaces.IsolatedTwinResults
forms:
  subject: 'an open Cantor patch subspace with $\aleph_1$ isolated twin pairs'
---
## Definition

Take a selective [space of Cantor patches with isolated twins](../../families/isolated-twin-deletions/index.md)
open in its ambient patch system.
Take $|A|$ equal to $\aleph_1$ and require $\mathfrak c$ isolated
points in $K$ and a discrete set of size $\mathfrak c$ in some
separable subspace of $K$.

For example, in the [modified system](../../families/isolated-twin-deletions/results/open-construction.md)
take $A$ to be a subset of size $\aleph_1$ of the reserved codes.

## Description

The [compact open base](../../families/isolated-twin-deletions/values/compact-open-basis.md)
gives [local compactness](../../families/isolated-twin-deletions/values/locally-compact.md).
The space has [countable extent](../../families/isolated-twin-deletions/values/countable-extent.md),
while its [square does not](../../families/isolated-twin-deletions/results/square-extent.md).
The [zero-set diagonal](../../families/isolated-twin-deletions/results/zero-set.md)
coexists with [failure of submetrizability](../../families/isolated-twin-deletions/values/not-submetrizable.md).
The least infinite size of a family of continuous
[binary tests separating its points](../../families/isolated-twin-deletions/results/binary.md)
is $\aleph_1$. Under the [continuum hypothesis](../../axioms/ch.md)
the condition on $|A|$ is the same as $|A|=\mathfrak c$.
