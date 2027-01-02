---
name: Cantor group with the points of a rigid subgroup doubled
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RigidSplit.Split
  module: TopologyByExample.Spaces.RigidSplit.Basic
forms:
  subject: the Cantor group with the points of a rigid subgroup doubled
---
## Definition

Let $X=\{0,1\}^{\mathbb N}$ be the group of sequences $x=(x_0,x_1,\dots)$ with termwise addition modulo two and the product topology. Fix a subgroup $G\subseteq X$ as in the theorem on the [rigid subgroup](results/rigid-subgroup.md).

For $y\in X\setminus\{0\}$ let $\sigma(y)$ be the term of $y$ that follows the first nonzero term. The space $S$ consists of all pairs $(x,s)$ of a sequence $x\in X$ and a function $s\colon G\to\{0,1\}$ with
$$
s(g)=\sigma(x+g)\qquad\text{for all }g\in G\setminus\{x\}.
$$
It has the subspace topology of $X\times\{0,1\}^G$. Let $\pi\colon S\to X$ be the projection $(x,s)\mapsto x$.

If $x\notin G$, then there is exactly one point of $S$ over $x$. If $x\in G$, then the value $s(x)$ is arbitrary. So there are two points over $x$. We write $x^i$ for the point with $s(x)=i$.

## Description

The space is [compact](compact.md), [Hausdorff](t2.md) and [zero-dimensional](zero-dimensional.md). Every point has a [sequence of disjoint open and closed sets](results/convergent-sets.md) that converges to it. Translations by members of $G$ act on $S$. They can be combined to homeomorphisms that [exchange two given points](results/exchanges.md) and move only
points near them.

On the other hand, the choice of $G$ restricts all continuous injections. A continuous injection from an open and closed subset $C$ into $S$ [does not decrease the measure of the projection](results/measure.md), and it acts as a [translation](results/translation.md) over some open subset of $X$. In particular, it cannot map $C$ onto a proper subset of $C$.
