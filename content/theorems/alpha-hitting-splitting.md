---
name: 'Every nonmeagre family is $\omega$-splitting'
kind: general
status: lean
lean: TopologyByExample.Alpha.omegaSplitting_of_nonmeagre
---
## Statement

Identify subsets of $\mathbb N$ with their characteristic functions
in Cantor space $\{0,1\}^{\mathbb N}$. Every
[nonmeagre](../glossary/meagre-and-nowhere-dense.md) family
$\mathcal I\subseteq\mathcal P(\mathbb N)$ is *$\omega$-splitting*.
Given any sequence $(A_i)$ of infinite subsets of $\mathbb N$,
there is one $B\in\mathcal I$ that
[splits](bounding-dominating-splitting-numbers.md) every $A_i$,
so both $A_i\cap B$ and $A_i\setminus B$ are infinite for each $i$.

## Proof

For $i,k\in\mathbb N$ and $\varepsilon\in\{0,1\}$ require that
the characteristic function have value $\varepsilon$ at some
$j\in A_i$ with $j>k$. Each requirement defines an open set since
one coordinate witnesses success. It is dense since any finite
prescription of bits leaves some such $j$ free.

There are only countably many requirements, so the complement
of their intersection is meagre. Some $B\in\mathcal I$ therefore
meets all the requirements. For every $i$ each bit occurs on
$A_i$ at arbitrarily large indices, as desired. $\blacksquare$

In particular every such family is
[$\omega$-hitting](alpha-hitting-comparison.md). The conclusion
about splitting can survive [passing to a small subfamily](alpha-hitting-strings.md)
under additional hypotheses.
