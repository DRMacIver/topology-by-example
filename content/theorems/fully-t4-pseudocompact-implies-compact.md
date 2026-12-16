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

Suppose that $X$ has an open cover $\mathcal U$ with no finite subcover.
Choose an open point-star refinement $\mathcal V$. For each $x\in X$ fix a
member $U(x)$ of $\mathcal U$ containing every member of $\mathcal V$ that
contains $x$. Recursively choose
$$
x_n\in X\setminus\bigcup_{m<n} U(x_m).
$$
This is possible at every stage since the union is finite. No member of
$\mathcal V$ can contain two terms $x_m,x_n$ with $m<n$, since then
$x_n\in U(x_m)$.

Let $S$ be the closure of $\{x_n:n\in\mathbb N\}$. For $y\in S$, each
member of $\mathcal V$ containing $y$ contains exactly one term $x_n$.
Any two such members give the same index because their intersection is
an open neighbourhood of $y$ and so meets the sequence. Thus $f(y)=n$
defines a real function on $S$. It is constant on $V\cap S$ for each
$V\in\mathcal V$, hence continuous.

Since [fully T₄ spaces are normal](fully-t4-implies-normal.md), the
Tietze extension theorem gives a continuous $F:X\to\mathbb R$ extending
$f$ from the closed set $S$. But $F(x_n)=n$ for every $n$, contradicting
pseudocompactness. $\blacksquare$
