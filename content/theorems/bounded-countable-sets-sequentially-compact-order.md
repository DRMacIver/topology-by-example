---
name: A first countable space with a linear order whose closed intervals are compact and whose countable sets are bounded is sequentially compact
kind: general
status: lean
lean: TopologyByExample.seqCompactSpace_of_countable_bddAbove_bddBelow
concerns:
  properties: [sequentially-compact, linearly-orderable]
---
## Statement

Let $X$ be a [first countable](../properties/first-countable.md) space and $<$ a linear order on
the set $X$ such that every closed interval $[a, b] = \{x : a \le x \le b\}$ is compact and every
countable subset of $X$ has an upper bound and a lower bound. Then $X$ is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

Let $(x_n)$ be a sequence in $X$. Its set of terms is countable, so it has a lower bound $a$ and an
upper bound $b$, and every $x_n$ lies in the compact set $[a, b]$. In a first countable space every
sequence in a compact set has a subsequence converging to a point of that set: a cluster point $y$
of the sequence exists by compactness, and choosing indices $n_1 < n_2 < \cdots$ with $x_{n_k}$ in
the $k$-th member of a decreasing countable neighbourhood base at $y$ gives a subsequence converging
to $y$. $\blacksquare$
