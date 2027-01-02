---
name: A convergent diagonal in a sequential space of countable fan tightness
kind: general
concerns:
  properties: [sequential, countable-fan-tightness]
status: lean
lean: TopologyByExample.FanTightness.diagonal_somewhere
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
Let $A_n\subseteq X$ for $n\in\mathbb N$ and suppose that
$x\in\bigcap_n\overline{A_n}$. There are a point $y\in X$,
strictly increasing indices $n_k$ and points $u_k\in A_{n_k}$
with $u_k\to y$.

## Proof

*Rows containing a point in every neighbourhood of $x$.*
If infinitely many $A_n$ contain a point $b$ with
$x\in\overline{\{b\}}$, take such a point from each of these rows,
in increasing order. Every open neighbourhood of $x$ contains them
all, so $y=x$ works.

*The remaining case.* Discard finitely many initial rows so that no
remaining row contains such a point, and renumber. By countable fan
tightness choose finite $B_n\subseteq A_n$ with
$x\in\overline{\bigcup_n B_n}$. Put
$$
C_n=\bigcup_{b\in B_n}\overline{\{b\}},
\qquad C=\bigcup_n C_n.
$$
Each $C_n$ is closed. The union $C$ misses $x$ but has $x$ in its
closure. By sequentiality some sequence $z_k\in C$ converges to a
point $y\notin C$.

Choose $n_k$ and $u_k\in B_{n_k}$ with $z_k\in\overline{\{u_k\}}$.
Every open neighbourhood of $y$ eventually contains $z_k$ and
therefore also $u_k$. Thus $u_k\to y$. For each $m$, the closed
set $\bigcup_{n\le m}C_n$ misses $y$ and hence eventually misses
$z_k$. It follows that $n_k\to\infty$. Pass to a subsequence with
strictly increasing indices $n_k$ and restore the original numbering.
$\blacksquare$
