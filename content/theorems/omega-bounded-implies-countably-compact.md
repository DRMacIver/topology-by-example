---
name: ω-bounded spaces are countably compact
kind: implication
hypotheses: [omega-bounded]
conclusion: countably-compact
status: lean
lean: TopologyByExample.countablyCompactSpace_of_omegaBounded
---
## Statement

Every [ω-bounded](../properties/omega-bounded.md) space is
[countably compact](../properties/countably-compact.md).

## Proof

Let $X$ be ω-bounded. We show that every sequence $x_0, x_1, \dots$ in $X$ has
a cluster point, a point every neighbourhood of which contains $x_n$ for
infinitely many $n$; by the
[equivalent form of countable compactness](../properties/countably-compact.md)
this proves that $X$ is countably compact.

The closure $K$ of the countable set $\{x_n : n \in \mathbb{N}\}$ is compact.
Suppose that no point of $K$ is a cluster point of the sequence. Then every
$y \in K$ has an open neighbourhood $V_y$ that contains $x_n$ for only finitely
many $n$. Finitely many of these, $V_{y_1}, \dots, V_{y_k}$, cover $K$, so
together they contain $x_n$ for only finitely many $n$. But every $x_n$ lies in
$K$, a contradiction. $\blacksquare$
