---
name: First countability from a locally compact compression
kind: general
concerns: {properties: [weakly-locally-compact, first-countable, t2]}
status: lean
lean: TopologyByExample.firstCountable_of_weaklyLocallyCompact_compression
---
## Statement

A [weakly locally compact](../properties/weakly-locally-compact.md) space
admitting a continuous injection into a
[first-countable](../properties/first-countable.md)
[Hausdorff](../properties/t2.md) space is first countable.

## Proof

Let $f : X \to Y$ be a continuous injection into a first-countable Hausdorff
space $Y$, and let $x \in X$. By weak local compactness, $x$ has a compact
neighbourhood $K$ in $X$. Because $K$ is compact and $Y$ is Hausdorff, the
continuous bijection $f|_K : K \to f(K)$ is a homeomorphism. Since $f(K)$ is a
subspace of the first-countable space $Y$, $K$ is first countable, so $x$ has a
countable neighbourhood base $\mathcal{B}$ in $K$. Because $K$ is a
neighbourhood of $x$ in $X$, every member of $\mathcal{B}$ is a neighbourhood
of $x$ in $X$, and every neighbourhood $U$ of $x$ in $X$ restricts to a
neighbourhood $U \cap K$ of $x$ in $K$ containing some member of $\mathcal{B}$.
Thus $\mathcal{B}$ is a countable neighbourhood base of $x$ in $X$.
$\blacksquare$
