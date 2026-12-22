---
name: Fully T₄ pseudocompact spaces are compact
kind: implication
hypotheses: [fully-t4, pseudocompact]
conclusion: compact
status: lean
lean: TopologyByExample.compactSpace_of_fullyT4Space_of_pseudocompactSpace
---
## Statement

Every [fully T₄](../properties/fully-t4.md)
[pseudocompact](../properties/pseudocompact.md) space is
[compact](../properties/compact.md).

## Proof

Let $\mathcal{U}$ be an open cover of $X$, and let $\mathcal{V}$ be an open
point-star refinement of $\mathcal{U}$: for each $x \in X$ there is
$U(x) \in \mathcal{U}$ containing every $V \in \mathcal{V}$ with $x \in V$.
Suppose for contradiction that $\mathcal{U}$ has no finite subcover. Choose a
sequence $(x_n)_{n \in \mathbb{N}}$ recursively so that
$x_m \notin \bigcup_{k < m} U(x_k)$; then no member of $\mathcal{V}$ contains
two distinct terms $x_n, x_m$. Set $S = \overline{\{x_n : n \in \mathbb{N}\}}$.
Every $y \in S$ lies in some $V \in \mathcal{V}$, which meets
$\{x_n : n \in \mathbb{N}\}$ in a unique term $x_{a(y)}$, and $a : S \to \mathbb{N}$
is locally constant on $S$, hence continuous as a real-valued function
$g : S \to \mathbb{R}$. Because $X$ is fully T₄ it is normal, so by the Tietze
extension theorem $g$ extends to a continuous function $G : X \to \mathbb{R}$
with $G(x_n) = n$ for all $n \in \mathbb{N}$, contradicting pseudocompactness.
$\blacksquare$
