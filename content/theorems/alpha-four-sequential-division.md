---
name: 'The Fréchet property from $\alpha_4$ and sequential division'
kind: general
concerns:
  properties: [alpha-4, sequential, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.SeqDivision.frechet
---
## Statement

Let $G$ be a group with a [sequential](../properties/sequential.md)
topology in which division is sequentially continuous. If $G$ has
[$\alpha_4$](../properties/alpha-4.md), it is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

It suffices to show that the sequential closure of every set $A$
is sequentially closed. Suppose $p_n\to x$ and for each $n$ we have
$a_{nm}\in A$ with $a_{nm}\to p_n$ as $m\to\infty$. Each row
$(a_{nm}p_n^{-1})_m$ converges to $1$. Take a
[diagonal subsequence](alpha-4-subsequence-diagonal.md) with
$a_{n_k m_k}p_{n_k}^{-1}\to 1$ and $n_k$ strictly increasing.

Division gives sequential continuity of inversion, hence of
multiplication. Multiplying these quotients by $p_{n_k}\to x$
gives $a_{n_k m_k}\to x$. Thus $x$ is in the sequential closure of
$A$, as required.
$\blacksquare$
