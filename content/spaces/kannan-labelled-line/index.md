---
name: Real line with Kannan–Rajagopalan–Hart labels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.KannanRamp.Space
  module: TopologyByExample.Spaces.SetTheoretic.Bundle02
forms:
  subject: the real line with Kannan–Rajagopalan–Hart labels
---
## Definition

Let $K$ be the [Kannan–Rajagopalan–Hart space](../kannan-rajagopalan-hart/index.md),
let $D=K^{\mathbb N}$ with the product topology, and let $o\in D$
have every coordinate equal to $-\infty$.

Take a copy of $D\times[0,1]$ for each integer $n$. Identify every
point $(d,1)$ in copy $n$ with $(o,0)$ in copy $n+1$, and give the
result the quotient topology. Each point has unique coordinates
$(h,d)$ with $h\in\mathbb R$ and $d\in D$, represented by
$(d,h-n)$ in copy $n$ for $n=\lfloor h\rfloor$.

## Description

Sliding each point forward one unit brings it to the central line
with label $o$. This gives a [contraction](contractible.md) of the
[Hausdorff](t2.md) space. Yet arbitrarily small copies of $K$ near
every point [exclude an H-space structure](h-space.md).
