---
name: Fan of fences with Fortissimo endpoints
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.FortissimoFence.raw_nontrivial}
lean:
  type: TopologyByExample.FortissimoFence.Space ℝ
  module: TopologyByExample.Spaces.FortissimoFence.Endpoints
forms:
  subject: the fan of fences with Fortissimo endpoints
---
## Definition

Use the [fan of fences](../../theorems/fortissimo-fence.md) with labels
$I=\mathbb R\cup\{p\}$. Each arm consists of the vertices and edges of
a half-infinite path and an endpoint $\infty$. An open set containing
a vertex must contain its incident edges. The initial vertices are
[all indistinguishable](t0.md). Neighbourhoods of an endpoint contain
a tail of its arm. At the distinguished label $p$ an open set containing
a vertex or edge must contain the corresponding point on cofinitely
many arms. One containing the endpoint must contain the endpoints
of all but countably many arms.

## Description

The fan is [contractible](contractible.md), [paracompact](paracompact.md)
and [strategically Rothberger](strategically-rothberger.md).
The endpoints form a [closed](results/endpoints.md)
[Fortissimo space](../fortissimo-uncountable/index.md) and prevent both [K-analyticity](k-analytic.md) and a
[Markov Rothberger strategy](markov-rothberger.md).

These five properties are unchanged on passing to the
[Kolmogorov quotient](../reduced-fortissimo-fence-fan/index.md).
