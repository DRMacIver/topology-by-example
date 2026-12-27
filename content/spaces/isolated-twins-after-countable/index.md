---
name: 'Cantor patch subspace with omitted limits and $\aleph_0$ isolated twin pairs'
family: isolated-twin-deletions
hypothesis: [selective, boundary, many-isolated, large-sample, countable]
hypothesis_phrase: '$K$ is selective, has uncountably many omitted limits in an ambient system admitting lower selections, and has $\mathfrak c$ isolated points and a discrete set of size $\mathfrak c$ inside a separable subspace, with $|A|$ equal to $\aleph_0$'
order: 4
witness:
  D: 'TopologyByExample.IsolatedTwins.after TopologyByExample.IsolatedTwins.countable_sub'
witness_proofs:
  selective: 'TopologyByExample.IsolatedTwins.after_selective TopologyByExample.IsolatedTwins.countable_sub'
  boundary: 'TopologyByExample.IsolatedTwins.after_obstruction TopologyByExample.IsolatedTwins.countable_sub'
  many-isolated: 'TopologyByExample.IsolatedTwins.after_many TopologyByExample.IsolatedTwins.countable_sub'
  large-sample: 'TopologyByExample.IsolatedTwins.after_sample TopologyByExample.IsolatedTwins.countable_sub'
  countable: 'TopologyByExample.IsolatedTwins.countable_size'
example: 'the original system with $A$ equal to a countably infinite subset of the reserved codes'
construction: base
lean:
  module: TopologyByExample.Spaces.IsolatedTwinResults
forms:
  subject: 'a Cantor patch subspace with omitted limits and $\aleph_0$ isolated twin pairs'
---
## Definition

Take a selective [space of Cantor patches with isolated twins](../../families/isolated-twin-deletions/index.md)
in an ambient system admitting lower selections. Require
$\overline K\setminus K$ to be uncountable.
Take $|A|$ equal to $\aleph_0$ and require $\mathfrak c$ isolated
points in $K$ and a discrete set of size $\mathfrak c$ in some
separable subspace of $K$.

For example, in the [original system](../../families/isolated-twin-deletions/results/boundary-construction.md)
take $A$ to be a countably infinite subset of the reserved codes.

## Description

The [omitted limits](../../families/isolated-twin-deletions/results/lost-compactness.md)
prevent even weak local compactness.
The [separable metrizable compression](../../families/isolated-twin-deletions/values/separable-compression.md)
can be obtained by appending one bit for each upper point to
the binary code.
The space is [ultranormal](../../families/isolated-twin-deletions/values/ultranormal.md)
and [countably paracompact](../../families/isolated-twin-deletions/values/countably-paracompact.md).
