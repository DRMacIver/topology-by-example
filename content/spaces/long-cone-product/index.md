---
name: Product of the long ray with the compactified strip over it
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces.LongConeProduct
  module: TopologyByExample.Theorems.Consolidated.DeepPart02
forms:
  subject: the product of the long ray with the compactified strip over it
---
## Definition

Let $L$ be the [long ray](../long-ray/index.md), with least point $0$, and let $M$ be the [one-point compactification](../../operators/one-point-compactification.md) of $L\times(0,1]$, with new point $\infty$. The space is the product $L\times M$.

Every compact subset of $L\times(0,1]$ is contained in $\{x:x\le\alpha\}\times[\varepsilon,1]$ for some $\alpha\in L$ and $\varepsilon\in(0,1)$, and these sets are compact. The sets
$$W(\alpha,\varepsilon)=\{\infty\}\cup\{(x,t):x>\alpha\text{ or }t<\varepsilon\},\qquad \alpha\in L,\ 0<\varepsilon<1,$$
form a neighbourhood base at $\infty$ in $M$. As a set, $M$ is the strip $L\times[0,1]$ with the bottom edge $L\times\{0\}$ collapsed to the point $\infty$. Its topology is coarser than the quotient topology: every neighbourhood of $\infty$ also contains all points $(x,t)$ with $x>\alpha$, for some $\alpha\in L$.

## Description

The space is $T_1$ and [completely regular](completely-regular.md), [weakly locally compact](weakly-locally-compact.md) and [sequentially compact](sequentially-compact.md). It is [path connected](path-connected.md) and [locally path connected](locally-path-connected.md).

It is [not normal](normal.md): the sets $L\times\{\infty\}$ and $\{(x,(x,1)):x\in L\}$ cannot be separated. It is [not first countable](first-countable.md) and [not separable](separable.md).
