---
name: Reduced fan of fences with Fortissimo endpoints
construction:
  operator: kolmogorov-quotient
  args: [fortissimo-fence-fan]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.FortissimoFence.nontrivial}
lean:
  type: SeparationQuotient (TopologyByExample.FortissimoFence.Space ℝ)
  module: TopologyByExample.Spaces.FortissimoFence.Endpoints
forms:
  subject: the reduced fan of fences with Fortissimo endpoints
---
## Definition

Take the [Kolmogorov quotient](../../operators/kolmogorov-quotient.md)
of the [fan of fences with Fortissimo endpoints](../fortissimo-fence-fan/index.md).
This identifies all initial vertices while retaining a
[closed copy of the endpoint space](results/endpoints.md).

## Description

The quotient is [$T_0$](../../properties/t0.md),
[paracompact](../../theorems/kolmogorov-quotient-paracompact.md)
and [contractible](../../theorems/kolmogorov-quotient-contractible.md).
In particular it is [acyclic](../../theorems/contractible-implies-acyclic.md).

The [winning Rothberger strategy](../../theorems/kolmogorov-quotient-strategically-rothberger.md)
passes to the quotient, as do the failures of
[Markov Rothberger](../../theorems/kolmogorov-quotient-markov-rothberger.md)
and [K-analyticity](../../theorems/kolmogorov-quotient-k-analytic.md).
