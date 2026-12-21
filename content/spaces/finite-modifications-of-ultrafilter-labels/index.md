---
name: Finite modifications of ultrafilter labels
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CrossPower.Space (Ultrafilter ℕ)
  module: TopologyByExample.Spaces.CrossPower
forms:
  subject: the space of finite modifications of ultrafilter labels
---
## Definition

Let $B$ be [the Stone–Čech compactification of the natural numbers](../stone-cech-naturals/index.md)
and label each coordinate $(b,n)\in I=B\times\mathbb N$ by $b$.
Let $X$ consist of all functions $f:I\to B$ that agree with the labels
at all but finitely many coordinates.

For $f\in X$ and $i\in I$, let $L_{f,i}(b)$ agree with $f$ off $i$
and take value $b$ at $i$. Give $X$ the topology in which $U$ is open
exactly when $L_{f,i}^{-1}[U]$ is open in $B$ for every $f$ and $i$.

## Description

Each [coordinate line](contains-beta-nat.md) is a copy of $B$.
Although the labels single out a particular function, the space is
[homogeneous](homogeneous.md). It has
[no nontrivial convergent sequences](has-nontrivial-convergent-sequence.md)
and hence [satisfies $\alpha_1$](../../theorems/not-has-nontrivial-convergent-sequence-implies-alpha-1.md).
