---
name: 'Compact-open character group of the $k$-Rothberger Boolean group under diamond'
construction: base
requires: [diamond]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.Alpha.CompactDual.Dual required_pos_diamond
  module: TopologyByExample.Spaces.AlphaTwoDual
forms:
  subject: 'the compact-open character group under diamond'
---
## Definition

Assume [diamond](../../axioms/diamond.md). Let $G$ be the
[$k$-Rothberger Boolean group](../diamond-k-rothberger-group/index.md)
and put $F=\mathbb Z/2\mathbb Z$ with the discrete topology.
A *character* is a continuous homomorphism $G\to F$.
Give the character group $D$ the subspace topology from the
[compact-open space](../../glossary/compact-open-topology.md)
$C_k(G,F)$.

Since [each compact set of $G$ lies in a block](../diamond-k-rothberger-group/results/blocks.md),
the [agreement neighbourhoods](../../theorems/compact-open-finite-agreement.md)
at $\chi\in D$ can be taken to be the sets of characters agreeing
with $\chi$ on one block $K_E$.

## Description

This [Boolean topological group](admits-topological-group-structure.md)
is [zero-dimensional](zero-dimensional.md) and has a
[separable metrizable compression](separable-compression.md).
It has [countable strong fan tightness](countable-strong-fan-tightness.md)
and is [nondiscrete](discrete.md), yet every
[compact set is finite](anticompact.md). Point evaluations separate
characters, so $D$ is Hausdorff. Hence it is
[sequentially discrete](../../theorems/anticompact-t1-implies-sequentially-discrete.md).
It has [no nontrivial convergent sequence](../../theorems/sequentially-discrete-implies-not-has-nontrivial-convergent-sequence.md)
and therefore [has $\alpha_1$](../../theorems/not-has-nontrivial-convergent-sequence-implies-alpha-1.md).

In particular $D$ [fails to be a $k_1$-space](../../theorems/k1-space-anticompact-t1-implies-discrete.md)
and therefore [fails to be a $k_2$-space](../../theorems/k2-space-implies-k1-space.md).
Both failures persist in [the full function space](results/functions.md).
The kernels of characters also give a
[countable $k$-cover of $G$ with no eventual selection](../diamond-k-rothberger-group/results/kernel-cover.md).
