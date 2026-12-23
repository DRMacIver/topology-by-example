---
name: Alexandroff duplicate of the Hofmann–Lawson space
construction:
  operator: alexandroff-duplicate
  args: [hofmann-lawson-space]
conditions:
  - {condition: nonempty, status: lean, lean: "TopologyByExample.AlexandroffDuplicate.nonempty"}
lean:
  type: TopologyByExample.AlexandroffDuplicate TopologyByExample.HofmannLawsonSpace
  module: TopologyByExample.Spaces.DuplicateHofmannLawson
forms:
  subject: the Alexandroff duplicate of the Hofmann–Lawson space
---
## Definition

Let $X$ be the [Hofmann–Lawson space](../hofmann-lawson-space/index.md). Its
[Alexandroff duplicate](../../operators/alexandroff-duplicate.md) has underlying set $X\times\{0,1\}$. Each point
$(x,1)$ is isolated. A basic neighbourhood of $(x,0)$ has the form
$$
(U\times\{0,1\})\setminus(F\times\{1\}),
$$
where $U$ is an open neighbourhood of $x$ in $X$ and $F$ is a finite subset of $X$.

## Description

The duplicate is [semiregular](semiregular.md) and [coherent](coherent.md). Since $X$ is [core-compact](../hofmann-lawson-space/core-compact.md)
and [not locally compact](../hofmann-lawson-space/locally-compact.md), the duplicate
[is core-compact](../../theorems/alexandroff-duplicate-core-compact.md) and
[is not locally compact](../../theorems/alexandroff-duplicate-locally-compact.md).
