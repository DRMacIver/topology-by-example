---
name: Collapsing a set containing an infinite closed discrete set of non-interior points destroys first countability
kind: general
status: lean
lean: TopologyByExample.Collapse.not_firstCountableTopology
concerns:
  properties: [first-countable, metrizable]
---
## Statement

Let $X$ be a [metrizable](../properties/metrizable.md) space, $A \subseteq X$ a closed set, and
$D \subseteq A$ an infinite set that is closed and discrete in $X$ and contains no interior point
of $A$. Then the quotient space $X/A$, obtained by identifying all points of $A$ with each other,
is not [first countable](../properties/first-countable.md).

## Proof

Fix a metric on $X$ and write $\pi$ for the quotient map and $p = \pi(A)$. Suppose that
$W_0 \supseteq W_1 \supseteq \cdots$ is a neighbourhood base at $p$. Choose distinct points
$d_0, d_1, \ldots$ of $D$. Each $\pi^{-1}(W_n)$ is a neighbourhood of $d_n$, and so is the ball
$B(d_n, 1/(n+1))$; their intersection is not contained in $A$, since $d_n$ is not interior to
$A$. Choose $x_n$ in it and outside $A$.

The set $F = \{x_0, x_1, \ldots\}$ is closed. Indeed, every point $y$ has a radius $r > 0$ such
that the ball $B(y, r)$ meets $D$ in at most the point $y$ ($D$ is closed and discrete). If $x_n$
lies in $B(y, r/2)$ and $1/(n+1) < r/2$, then $d_n \in B(y, r)$, so $d_n = y$, which happens for
at most one $n$. So $B(y, r/2)$ contains only finitely many of the $x_n$, and the family of
singletons $\{x_n\}$ is locally finite; a locally finite union of closed sets is closed.

Since $F$ misses $A$, its image $\pi(F)$ is closed and does not contain $p$. So
$X/A \setminus \pi(F)$ is a neighbourhood of $p$ and contains some $W_n$. But
$\pi(x_n) \in W_n \cap \pi(F)$, a contradiction. $\blacksquare$
