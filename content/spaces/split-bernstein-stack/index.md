---
name: Split Bernstein stack
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SplitBernsteinStack.nontrivial, lean_proof: '@Nontrivial.to_nonempty _ TopologyByExample.SplitBernsteinStack.nontrivial'}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SplitBernsteinStack.nontrivial}
lean:
  type: TopologyByExample.SplitBernsteinStack.Space
  module: TopologyByExample.Spaces.SplitBernsteinStack
forms:
  subject: the split Bernstein stack
---
## Definition

Take [Brian's stack](../brian-stack/index.md) with Bernstein levels
$X_n$ for $n\in\mathbb N$. These sets partition the real line and
each meets every uncountable Euclidean closed set. At $x\in X_n$
a basic neighbourhood consists of $x$ and the points of lower levels
in a Euclidean open neighbourhood of $x$.

Use the two subspaces
$$
L=\bigcup_{k\in\mathbb N}X_{2k},\qquad
R=X_0\cup\bigcup_{k\in\mathbb N}X_{2k+1}.
$$
The **split Bernstein stack** is the
[disjoint sum](../../operators/sum.md) $L\sqcup R$.

## Description

Keeping arbitrarily high levels on each side makes the sum
[Lindelöf](lindelof.md). It is also [scattered](scattered.md).
Duplicating the bottom level gives uncountably many isolated pairs
forming a closed set in the square. Thus the sum
[has a non-Lindelöf square](lindelof-square.md) and is
[not $\omega$-Lindelöf](omega-lindelof.md).
