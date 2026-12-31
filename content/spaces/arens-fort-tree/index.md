---
name: Arens–Fort space on a binary tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BranchRows.Space
  module: TopologyByExample.Spaces.ArensFortTree
forms:
  subject: the Arens–Fort space on a binary tree
---
## Definition

Give each finite binary word $s$ a row of isolated points
$$
R_s=\{(s,k):k\in\mathbb N\}.
$$
Add a **tip** for each infinite binary sequence $x$. Write $x|n$ for its
prefix of length $n$. A basic neighbourhood of $x$ consists of $x$ and
$$
\{(x|n,k):n\ge N,\ k\ge f(n)\}
$$
for some $N\in\mathbb N$ and $f:\mathbb N\to\mathbb N$.

## Description

Each [branch is an open copy of the Arens–Fort space](results/branch.md).
Two distinct branches [share only finitely many rows](zero-dimensional.md). Compare the
[Ψ-space of all binary branches](../psi-full-tree/index.md), where each
word gives just one isolated point.

The independent cutoffs $f(n)$ make the space
[sequentially discrete](sequentially-discrete.md).
Yet [closure at a tip](results/closure.md) can be detected by infinite sets
lying in single rows, giving the [Pytkeev property](pytkeev.md).

The space has a [clopen base](zero-dimensional.md).
But the [countable dense set of isolated points](separable.md) and the
[closed discrete set of tips](closed-discrete-continuum.md) together
[rule out every finite bound on covering dimension](../../theorems/separable-closed-discrete-continuum-implies-not-finite-dimensional.md).
