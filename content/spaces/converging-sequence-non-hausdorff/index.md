---
name: "Convergent sequence of non-Hausdorff compact spaces"
aliases: ['converging sequence of non-Hausdorff spaces', 'one-point compactification of countably many copies of the one-point compactification of the sequential fan']
cross_ids:
  pi-base: S000186
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "OnePoint (OnePoint TopologyByExample.SequentialFan × ℕ)"
  module: TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
---
## Definition

Let $Y$ be the [one-point compactification of the sequential fan](../opc-sequential-fan/index.md),
with $v$ the vertex of the fan, and give $\mathbb{N}$ the discrete topology. The space $X$ is the
[one-point compactification](../../operators/one-point-compactification.md) of the product
$Y \times \mathbb{N}$: the set $(Y \times \mathbb{N}) \cup \{\infty\}$, in which a set $W$ is open
exactly when $W \cap (Y \times \mathbb{N})$ is open in $Y \times \mathbb{N}$ and, in case
$\infty \in W$, the set $(Y \times \mathbb{N}) \setminus W$ is compact.

So $X$ consists of the copies $Y \times \{k\}$ of $Y$, each open in $X$, and the point $\infty$.
Equivalently, the sets
$$T_n = \{\infty\} \cup \bigcup_{k \ge n} Y \times \{k\}, \qquad n \in \mathbb{N},$$
form a [neighbourhood base at $\infty$](results/neighbourhoods-of-infinity.md): the copies of $Y$
converge to $\infty$, as the points of a convergent sequence converge to its limit.

## Description

The space is [compact](compact.md), [countable](countable.md), [T₁](t1.md) and
[scattered](scattered.md), so it is totally disconnected, since
[scattered T₁ spaces are totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md),
and sequentially compact, since
[compact countable spaces are sequentially compact](../../theorems/compact-countable-implies-sequentially-compact.md).
It is [semiregular](semiregular.md), and [not first countable](first-countable.md), since the sequential
fan inside each copy of $Y$ is not.

The vertices $(v, k)$,
$k \in \mathbb{N}$, are infinitely many points that are not isolated, while in $Y$ every point other
than $v$ and the point at infinity is isolated. So
[$X$ is not homeomorphic to $Y$](results/not-homeomorphic-to-opc-sequential-fan.md).
