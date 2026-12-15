---
name: Path connected linearly orderable spaces are first countable
kind: implication
hypotheses: [path-connected, linearly-orderable]
conclusion: first-countable
status: lean
lean: TopologyByExample.firstCountableTopology_of_pathPreconnected_orderTopology
lean_proof: "by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.firstCountableTopology_of_pathPreconnected_orderTopology"
---
## Statement

Every [path connected](../properties/path-connected.md) [linearly orderable](../properties/linearly-orderable.md) space is [first countable](../properties/first-countable.md).

## Proof

Let $x \in X$. We show that if some point exceeds $x$, then there is a sequence $b_n > x$ such that every neighbourhood of $x$ contains some $b_n$; the same argument on the other side gives a sequence below $x$, and the intervals between these sequences form a countable base at $x$.

Choose $y > x$ and a path $\gamma\colon [0,1] \to X$ from $x$ to $y$. Let $t_0$ be the largest $t$ with $\gamma(t) = x$. The set $\gamma((t_0, 1])$ is connected, hence order convex, and contains $y$ but not $x$, so it lies in $\{z : z > x\}$. By continuity at $t_0$, the points $b_n = \gamma(t_0 + 1/n)$ (for large $n$) satisfy $b_n > x$, and every set $\{z : z < b\}$ with $b > x$ contains $b_n$ for large $n$. $\blacksquare$
