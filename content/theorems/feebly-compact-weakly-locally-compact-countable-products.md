---
name: 'Countable products of feebly compact spaces with compact neighbourhoods'
kind: general
concerns:
  properties: [feebly-compact, weakly-locally-compact]
status: lean
lean: TopologyByExample.FeeblyCompactSpace.pi_of_weaklyLocallyCompact
---
## Statement

A product $\prod_{i\in\mathbb N}X_i$ of spaces that are
[feebly compact](../properties/feebly-compact.md) and
[weakly locally compact](../properties/weakly-locally-compact.md)
is feebly compact.

## Proof

Given a sequence $(W_n)$ of nonempty open sets in the product, choose
a nonempty basic open box $\prod_i U_{n,i}$ inside each $W_n$.
Start with $S_0=\mathbb N$. At stage $i$, take a compact $C_i\subseteq X_i$
and an infinite $S_{i+1}\subseteq S_i$ such that $C_i$ meets $U_{n,i}$
for every $n\in S_{i+1}$. This is possible by the
[compact set lemma](feebly-compact-weakly-locally-compact-subsequence.md).

Choose strictly increasing $m_j\in S_{j+1}$. In the box for $m_j$ choose
a point $x_j$ with $x_j(i)\in C_i$ for $i\le j$. Then
$$
x_j\in\prod_i\bigl(C_i\cup\{x_k(i):k<i\}\bigr)
$$
for every $j$. The displayed product is compact. A cluster point of
$(x_j)$ therefore has every neighbourhood meeting infinitely many terms
of $(W_n)$. $\blacksquare$
