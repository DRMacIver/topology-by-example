---
name: Regular spaces with a σ-locally finite base are countably paracompact
kind: implication
hypotheses: [regular, sigma-locally-finite-base]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.countablyParacompactSpace_of_regularSpace_of_sigmaLocallyFiniteBase
---
## Statement

Every [regular](../properties/regular.md) space with a
[σ-locally finite base](../properties/sigma-locally-finite-base.md) is
[countably paracompact](../properties/countably-paracompact.md).

## Proof

Write the base as a union of locally finite families $\mathcal B_j$ for
$j\in\mathbb N$. By the [closed-set criterion for countable paracompactness](perfectly-normal-implies-countably-paracompact.md),
it suffices, given any decreasing sequence of closed sets $F_n$ with empty
intersection, to find open sets $G_n\supseteq F_n$ whose closures have empty
intersection.

For each $n$, remove from $X$ the closures of all basis sets $B$ in the
first $n+1$ families for which $\overline B\cap F_n=\varnothing$.
Call the remaining set $G_n$. It contains $F_n$ and is open: in each family
the selected closures are locally finite, so their union is closed, and
only finitely many families are used.

Given $x\in X$, choose $n$ with $x\notin F_n$. By regularity, $x$ has an open
neighbourhood whose closure misses $F_n$. Choose a basis set $B\in\mathcal B_j$
containing $x$ inside this neighbourhood, and put $m=\max(n,j)$. Then
$\overline B$ misses $F_m\subseteq F_n$, so $G_m$ is disjoint from $B$.
Since $B$ is open, $x\notin\overline{G_m}$. Thus no point belongs to every
$\overline{G_n}$. $\blacksquare$
