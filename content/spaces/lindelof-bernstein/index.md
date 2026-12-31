---
name: One-point Lindelöf extension of a Bernstein set
construction:
  operator: one-point-lindelof-extension
  args: [bernstein-set]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.LindelofExtension TopologyByExample.BernsteinSet.Space
  module: TopologyByExample.Theorems.LindelofBernstein
forms:
  subject: the one-point Lindelöf extension of a Bernstein set
---
## Definition

Take a [Bernstein set](../bernstein-set/index.md) $B$ in the real line
with its subspace topology. Form its [one-point Lindelöf extension](../../operators/one-point-lindelof-extension.md)
by adjoining a point $\infty$ whose open neighbourhoods are the
complements of countable relatively closed subsets of $B$.

## Description

A subset of $B$ has $\infty$ in its closure precisely when its
closure in $B$ is uncountable. Thus a countable dense subset of $B$
approaches $\infty$ in the sense of closure. In contrast, the point
$\infty$ is isolated in each compact subspace containing it, since the
[trace on $B$ is compact](../../theorems/one-point-lindelof-extension-compact-trace.md)
and [countable](../bernstein-set/compact-sets-countable.md).

The space is [pseudoradial with countable tightness](../../theorems/lindelof-bernstein-tightness.md)
and has a countable $k$-network. It fails both compact coherence and
countable fan tightness.
