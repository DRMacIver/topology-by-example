---
name: Jones chain of long rays
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.LongRayChain
  module: TopologyByExample.Spaces.CountablyCompactChains
forms:
  subject: the Jones chain of long rays
---
## Definition

Let $L$ be the [long ray](../long-ray/index.md), with least point $0=(0,0)$, and let $1=(1,0)\in L$. The space is the [Jones chain](../../glossary/jones-chain.md) $J(L,\{0\},\{1\})$. It consists of copies of $L$ indexed by the integers and of two ends $-\infty$ and $+\infty$. Consecutive copies are glued at one point, alternately at $0$ and at $1$. A neighbourhood of an end contains all copies far enough in its direction.

## Description

The arcs from $0$ to $1$ in the copies of $L$ form an arc from $-\infty$ to $+\infty$. The remaining part $\{x\in L:x>1\}$ of each copy is attached to this arc at the point $1$ of the copy. So two such parts are attached at each point where copies are glued at $1$. The space is [path connected](path-connected.md) and [locally path connected](locally-path-connected.md). It is $T_1$ and [completely normal](completely-normal.md), [first countable](first-countable.md) and [sequentially compact](sequentially-compact.md).

It is [not weakly locally compact](weakly-locally-compact.md), since every neighbourhood of an end contains a closed copy of $L$. It is [not separable](separable.md).
