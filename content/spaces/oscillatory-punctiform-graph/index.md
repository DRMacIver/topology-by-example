---
name: Oscillatory punctiform graph
aliases: [Rational oscillation graph]
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
  - condition: nontrivial
    status: lean
    lean: instance
lean:
  type: TopologyByExample.OscillatoryGraph.Space
  module: TopologyByExample.Spaces.OscillatoryGraph
forms:
  subject: the oscillatory punctiform graph
---
## Definition

Enumerate the rational numbers without repetition as $(q_n)_{n\in\mathbb N}$.
For each $n$, put $a_n=(1/2)^n/2$ and define
$$
s_n(x)=
\begin{cases}
\sin\bigl(1/(x-q_n)\bigr),&x\ne q_n,\\
0,&x=q_n.
\end{cases}
$$
The series
$$g(x)=\sum_{n=0}^{\infty}a_ns_n(x)$$
converges uniformly, since $|a_ns_n(x)|\le a_n$ and the weights form a convergent geometric series.
The **oscillatory punctiform graph** is
$$G=\{(x,g(x)):x\in\mathbb R\},$$
with its subspace topology in $\mathbb R^2$.

## Description

The graph is [connected](connected.md), [completely metrizable](completely-metrizable.md),
and [second countable](second-countable.md). Projection onto the first coordinate is a
[continuous bijection onto the real line](results/projection.md), although $g$ is
[discontinuous at every rational number](results/continuity-points.md).

The graph is *punctiform*: [every compact connected subset has at most one point](results/compact-subsets.md).
Consequently it is [totally path disconnected](totally-path-disconnected.md).
[Every point is a cut point](results/cut-points.md), and the connected graph portions
above disjoint intervals show that it is [not biconnected](biconnected.md).

Nevertheless, it [has a countable dispersion set](has-countable-dispersion-set.md):
deleting the graph points above the rational numbers leaves a totally disconnected space.
