---
name: Anticompact T₁ spaces are sequentially discrete
kind: implication
hypotheses: [anticompact, t1]
conclusion: sequentially-discrete
status: lean
lean: TopologyByExample.AnticompactSpace.sequentiallyDiscreteSpace
cross_ids:
  pi-base: [T000413]
---
## Statement

Every [anticompact](../properties/anticompact.md) [T₁](../properties/t1.md) space
is [sequentially discrete](../properties/sequentially-discrete.md).

## Proof

Let $X$ be anticompact and T₁, and let $(x_n)$ converge to $x$ in $X$. The set
$K = \{x\} \cup \{x_n : n \in \mathbb{N}\}$ is compact: in an open cover of $K$,
one member contains $x$, so it contains $x_n$ for all $n \ge N$, for some $N$, and
finitely many further members cover $x_0, \dots, x_{N-1}$. Since $X$ is
anticompact, $K$ is finite, and so is $F = K \setminus \{x\}$. A finite set is
closed in a T₁ space, so $X \setminus F$ is an open set containing $x$, and
$x_n \in X \setminus F$ for all $n \ge M$, for some $M$. For such $n$ the point
$x_n$ lies in $K$ but not in $F$, so $x_n = x$. $\blacksquare$
