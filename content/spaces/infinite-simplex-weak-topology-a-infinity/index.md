---
name: 'Infinite simplex with absorbing weak topology'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.InfiniteSimplexWeak
  module: TopologyByExample.Spaces.InfiniteSimplexWeakTopology
forms:
  subject: 'the infinite simplex with absorbing weak topology'
---
## Definition

The underlying set is the infinite simplex $\Delta^\infty$, consisting of all finitely supported functions $f : \mathbb{N} \to [0, \infty)$ with $\sum_{i \in \mathbb{N}} f(i) = 1$. For each $n \in \mathbb{N}$, the $n$-th vertex $z_n$ is the indicator function of $\{n\}$, and the $n$-th face $\Delta^n = \{f \in \Delta^\infty : f(i) = 0 \text{ for all } i > n\}$ is identified with the standard Euclidean $n$-simplex. A subset $U \subseteq \Delta^\infty$ is *weakly open* if $U \cap \Delta^n$ is open in the Euclidean topology on $\Delta^n$ for every $n \in \mathbb{N}$. A subset $U \subseteq \Delta^\infty$ is open in the space if it is weakly open and, for every $n \in \mathbb{N}$ with $z_{n+1} \in U$, the set $\Delta^n \setminus U$ is finite.

This family is a topology coarser than the weak topology: finite intersections preserve finiteness of $\Delta^n \setminus U$ (a finite union of finite sets is finite), and arbitrary unions preserve it through a member containing $z_{n+1}$.

## Description

The space is [nondegenerate](nondegenerate.md), [connected by embedded arcs](embedded-arc-connected.md), [strategically Rothberger](strategically-rothberger.md), [separable](separable.md) and [hemicompact](hemicompact.md), hence [T₁](../../theorems/embedded-arc-connected-implies-t1.md), [arc connected](../../theorems/embedded-arc-connected-implies-arc-connected.md), [Rothberger](../../theorems/strategically-rothberger-implies-rothberger.md) and [σ-compact](../../theorems/hemicompact-implies-sigma-compact.md). It is [not compact](compact.md), [not locally Hausdorff](locally-hausdorff.md) and [not extremally disconnected](extremally-disconnected.md).
