---
name: A marked line at the double of the evaluation power
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.MarkedLine.Space
  module: TopologyByExample.Spaces.MarkedLine
forms:
  subject: the marked line at the double of the evaluation power
---
## Definition

Let $V$ be the [one-point compactification of the rationals](../opc-rationals/index.md),
let $P=V^{V^{\mathbb N}}$ be its [evaluation power](../evaluation-power/index.md)
and let $Y$ be the [double of $P$](../evaluation-glue/index.md) along
the evaluation points $e_n(g)=g(n)$. Fix a sequence of
[labels](results/labels.md) $b_i\in Y$ realizing every finite
coordinate pattern in each copy of $P$.

Form $X$ from a disjoint copy of the real line and $Y$. Fix the pairing
bijection $\pi:\mathbb N^2\to\mathbb N$ given by
$$
\pi(i,n)=
\begin{cases}
n^2+i & \text{if }i<n,\\
i^2+i+n & \text{if }i\ge n.
\end{cases}
$$
Mark the points $\pi(i,n)$ and $-\pi(i,n)$ on the line with label $b_i$.

A set is open when it has open traces on the line and on $Y$ and,
for every label $b_i$ it contains, it also contains both marked points
$\pm\pi(i,n)$ for all sufficiently large $n$. The bound may depend on
$i$. Unions and finite intersections preserve these tests.
The line is open and $Y$ is closed. Both carry their original
topologies, since an open set of $Y$ extends to an open set of $X$ by
adding the whole line.

## Description

The space is [weak Hausdorff](weak-hausdorff.md), hence
[$k_2$-Hausdorff](../../theorems/weak-hausdorff-implies-k2-hausdorff.md),
and has [closed retracts](closed-retracts.md).
Nevertheless it [fails coherence](coherent.md) and so
[cannot be KC](../../theorems/kc-implies-coherent.md).
