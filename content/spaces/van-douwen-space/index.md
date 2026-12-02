---
name: Van Douwen's anti-Hausdorff Fréchet space
aliases: [Van Douwen's compact space with unique sequential limits]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily
  module: TopologyByExample.Spaces.VanDouwenProperties
cross_ids:
  pi-base: S000161
references:
  - {source: van-douwen-1993-anti-hausdorff, locator: 'Sections 5–7, pp. 149–155'}
forms:
  subject: Van Douwen's space
---
## Definition

A family $\mathcal A$ of infinite subsets of $\mathbb N$ is *almost disjoint*
if any two distinct members have finite intersection. It is *maximal* if every
infinite subset of $\mathbb N$ meets some member infinitely. Call $S\subseteq
\mathbb N$ *positive* when infinitely many members of $\mathcal A$ meet $S$
infinitely.

Choose an infinite maximal almost-disjoint family $\mathcal A$ and a map
$L:\mathcal A\to\mathbb N$ such that, for every positive $S$ and every
$n\in\mathbb N$, infinitely many $A\in\mathcal A$ satisfy both
$L(A)=n$ and $|A\cap S|=\aleph_0$. Such a
[labelled family exists](../../theorems/countable-slicing-of-mad-family.md).
Give $\mathbb N$ the topology with closed subbasis
$$\{B\cup\{L(A)\}: A\in\mathcal A,\ B\subseteq A\}.$$
This is Van Douwen's space $X$.

## Description

The space is [countable](countable.md), [compact](compact.md),
[$T_1$](t1.md) and [hyperconnected](hyperconnected.md).
It is [Fréchet–Urysohn](frechet-urysohn.md), and every convergent sequence
has a [unique limit](results/unique-sequential-limits.md).
It is nevertheless non-Hausdorff: two nonempty open sets always intersect.
Consequently it is [not first countable](first-countable.md).
It admits a partition into two nondegenerate connected sets, so it is
[not biconnected](biconnected.md).
