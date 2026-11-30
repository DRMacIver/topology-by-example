---
name: First uncountable ordinal
aliases: ['$\omega_1$', 'open ordinal space $[0, \Omega)$', "the space of countable ordinals"]
cross_ids:
  steen-seebach: [42]
  pi-base: S000035
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OmegaOne
  module: TopologyByExample.Spaces.OmegaOne
references:
  - {source: steen-seebach-2e, locator: "Example 42", note: 'as the open ordinal space $[0, \Omega)$'}
forms:
  subject: the first uncountable ordinal
---
## Definition

Let $\omega_1$ be the first uncountable ordinal: the set of countable ordinals,
well ordered by $<$. The space $\omega_1$ carries the order topology, with
subbase the rays $\{s : s < \beta\}$ and $\{s : s > \alpha\}$. For
$\alpha \le \beta$ write $[\alpha, \beta] = \{s : \alpha \le s \le \beta\}$, and
write $[0, \beta) = \{s : s < \beta\}$.

Two facts about $\omega_1$ are used throughout:
[every initial segment $[0, \alpha)$ is countable](results/initial-segments-countable.md),
and hence so is every $[0, \alpha]$, and
[every countable subset of $\omega_1$ is bounded above](results/countable-sets-bounded.md).
Each $[0, \alpha]$ is [open](results/closed-initial-segments-open.md), being the
ray $\{s : s < \alpha + 1\}$.

## Description

The space is [linearly orderable](linearly-orderable.md), hence Hausdorff, since
[linearly orderable spaces are Hausdorff](../../theorems/linearly-orderable-implies-t2.md).
It is [first countable](first-countable.md),
[weakly locally compact](weakly-locally-compact.md) and
[ω-bounded](omega-bounded.md), hence countably compact, since
[ω-bounded spaces are countably compact](../../theorems/omega-bounded-implies-countably-compact.md),
but [not compact](compact.md). Hence it is not separable, since
[separable ω-bounded spaces are compact](../../theorems/separable-omega-bounded-implies-compact.md),
and not Lindelöf, since
[countably compact Lindelöf spaces are compact](../../theorems/lindelof-countably-compact-implies-compact.md).

It is sequentially compact, because
[first countable spaces are Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md),
[Fréchet–Urysohn spaces are sequential](../../theorems/frechet-urysohn-implies-sequential.md)
and
[sequential countably compact spaces are sequentially compact](../../theorems/sequential-countably-compact-implies-sequentially-compact.md).
It is therefore not metrizable, since
[sequentially compact metrizable spaces are compact](../../theorems/metrizable-sequentially-compact-implies-compact.md).
So a sequentially compact, first countable, weakly locally compact Hausdorff
space need not be compact.

Being linearly orderable, it is completely normal, since
[linearly orderable spaces are completely normal](../../theorems/linearly-orderable-implies-completely-normal.md),
but it is [not perfectly normal](perfectly-normal.md).
