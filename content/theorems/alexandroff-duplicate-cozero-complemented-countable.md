---
name: Cozero complementation of an Alexandroff duplicate forces countability of a separable Lindelöf T₁ space
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~arg1.t1, ~arg1.separable, ~arg1.lindelof, ~result.cozero-complemented, arg1.countable]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.countable_of_cozeroComplemented
---
## Statement

Suppose $X$ is [separable](../properties/separable.md),
[Lindelöf](../properties/lindelof.md) and [T₁](../properties/t1.md).
If its [Alexandroff duplicate](../operators/alexandroff-duplicate.md)
is [cozero complemented](../properties/cozero-complemented.md), then
$X$ is [countable](../properties/countable.md).

## Proof

Choose a countable dense set $D$ in $X$. Its outer copy $U$ is a countable
union of clopen singletons and hence a cozero set. Let $V$ be a disjoint
cozero set with $U\cup V$ dense.

The projection $\pi$ is locally constant on $V$. Outer points are isolated.
If the inner point over $x$ is in $V$, then some open neighbourhood $W$
of $x$ has all outer points over $W\setminus\{x\}$ in $V$. Since $V$ misses
$U$, the open set $W\setminus\{x\}$ misses $D$ and is empty. Hence $x$ is
isolated in $X$.

The [duplicate is Lindelöf](alexandroff-duplicate-lindelof.md).
The cozero set $V$ is a countable union of closed sets, so it too is
Lindelöf. Covering $V$ by its relatively open fibres shows that $\pi(V)$
is countable. Every outer point belongs to $U\cup V$ by density, giving
$X=D\cup\pi(V)$. $\blacksquare$
