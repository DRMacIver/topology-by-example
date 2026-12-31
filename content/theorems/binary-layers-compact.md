---
name: Compact neighbourhoods on binary layers
kind: general
concerns: {properties: [weakly-locally-compact, compact]}
status: lean
lean: TopologyByExample.PrefixLayers.Diagram.compact_neighbourhoods
---
## Statement

Let $K$ be a [compact](../properties/compact.md) space. For each $i\in I$ choose a nonempty clopen set
$V_i\subseteq K$ and a binary word $s_i(n)$ of length $n$ for each
$n<\omega$. Require that for $i\ne j$ the words $s_i(n)$ and $s_j(n)$
are distinct for all sufficiently large $n$.

Take disjoint open copies $K_s$ of $K$ indexed by the finite binary words.
Add one point $p_i$ for each $i\in I$, with neighbourhood base
$$
W(i,m)=\{p_i\}\cup\bigcup_{n\ge m}\{s_i(n)\}\times V_i.
$$
Call the result a *binary layer space* based on $K$, with *tips* $p_i$,
*regions* $V_i$ and *layers* $K_s$. The same definition makes sense for
any space $K$. When $K$ is compact, every point has a compact
neighbourhood, so the space is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

A point in a layer has that whole layer. At $p_i$ take $W(i,0)$.
An open cover has a member containing $p_i$. This covers $W(i,m)$ for
some $m$. What remains is contained in finitely many compact copies of
$V_i$, each itself contained in $W(i,0)$. Finitely many members of the
cover suffice for those copies. $\blacksquare$
