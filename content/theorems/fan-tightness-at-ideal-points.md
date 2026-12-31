---
name: 'Countable fan tightness at ideal points from finite selections in decreasing sequences'
kind: general
concerns:
  properties: [countable-fan-tightness]
status: lean
lean: TopologyByExample.FiniteEnds.fan
---
## Statement

Adjoin points $p_i$ to discrete $\mathbb N$. For each $i$ fix an
ideal $\mathcal I_i$ on $\mathbb N$ containing the finite sets
and use basic neighbourhoods $\{p_i\}\cup(\mathbb N\setminus A)$
for $A\in\mathcal I_i$.

Suppose that for every $i$ and every decreasing sequence of sets
$Q_n\notin\mathcal I_i$ there are finite $F_n\subseteq Q_n$ with
$\bigcup_n F_n\notin\mathcal I_i$. Then the extension has [countable fan tightness](../properties/countable-fan-tightness.md).

## Proof

When a set in the given sequence contains the target point, just use
that point. This deals with all isolated targets. Otherwise, at $p_i$
the traces $V_n$ of the given sets on $\mathbb N$ are all outside
$\mathcal I_i$. So are the decreasing sets $Q_n=\bigcup_{j\ge n}V_j$.
Choose finite $F_n\subseteq Q_n$ with union outside $\mathcal I_i$.

Take $B_j=V_j\cap\bigcup_{n\le j}F_n$. These sets are finite and
their union contains every $F_n$, since every point of $F_n$ is in
some $V_j$ with $j\ge n$. Therefore $p_i$ belongs to the closure
of $\bigcup_j B_j$. $\blacksquare$

The hypothesis on the ideals
[persists when an almost disjoint family is adjoined](fan-tightness-almost-disjoint-extension.md).
