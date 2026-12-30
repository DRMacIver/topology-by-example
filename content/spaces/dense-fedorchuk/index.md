---
name: A countably compact trace in Fedorchuk’s compactum
construction: base
requires: [diamond]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.Independence.DenseFedorchuk.Space required_pos_diamond
  module: TopologyByExample.Spaces.Independence.DenseFedorchuk
forms:
  subject: the Fedorchuk trace
---
## Definition

Assume [diamond](../../axioms/diamond.md). In
[Fedorchuk’s compactum](../fedorchuk-compactum/index.md) take an
infinite discrete sequence $D$. Choose the
[countably compact subspace](../../theorems/countably-compact-dense-discrete-trace.md)
$D\subseteq S\subseteq\overline D$ of size at most $\mathfrak c$,
closing the seed under choices of cluster points and common closure
points of pairs of sequences. Give $S$ its subspace topology.

## Description

This [ultranormal](ultranormal.md) space has
[dense isolated points](dense-isolated-points.md) and is both
[countably compact](countably-compact.md) and [anticompact](anticompact.md).
It is [uncountable](cardinality-aleph-one.md), so countable compactness
prevents discreteness. Thus no homeomorphism can exchange an isolated
point and a nonisolated one.

It has [countable spread](../../properties/countable-spread.md) by
[hereditary separability](hereditarily-separable.md). Under the
[Proper Forcing Axiom](../../axioms/pfa.md) every regular space of
countable spread is [hereditarily Lindelöf](../../theorems/pfa-regular-spread-hereditarily-lindelof.md).
A countably compact space with those properties would then be compact
and, if anticompact, finite.
