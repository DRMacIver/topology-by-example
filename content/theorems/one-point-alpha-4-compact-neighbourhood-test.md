---
name: 'Compact neighbourhoods from $\alpha_4$ and Fréchet selection at infinity'
kind: general
concerns:
  properties: [pointwise-countable-type, alpha-4, frechet-urysohn, weakly-locally-compact]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.compact_neighbourhood_of_four
---
## Statement

Suppose the closure of every compact subset of $X$ is compact.
Assume the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ has [$\alpha_4$](../properties/alpha-4.md), and that whenever
$\infty$ belongs to the closure of a set there is a sequence in that
set converging to $\infty$. Let $K$ be a compact subset of $X$ with a countable outer base, meaning countably many open neighbourhoods of
$K$ such that each open neighbourhood of $K$ contains one of them.
Then $K$ has a compact neighbourhood.

## Proof

Let $(V_n)$ be a decreasing open outer base at $K$. Suppose none
is contained in a compact set. Then $\infty$ lies in the closure
in $X^*$ of each $V_n$, so take a sequence in each $V_n$ tending
to $\infty$. By [diagonal selection](alpha-4-subsequence-diagonal.md)
there are strictly increasing indices $n_i$ and points
$x_i\in V_{n_i}$ with $x_i\to\infty$.

Yet $K\cup\{x_i:i\in\mathbb N\}$ is compact. Given an open cover,
take finitely many members covering $K$. Their union contains one
$V_n$ and therefore all but finitely many $x_i$. By hypothesis the
closure of this compact set is also compact. Its complement in $X^*$
is a neighbourhood of $\infty$ missing the entire sequence, a
contradiction. $\blacksquare$
