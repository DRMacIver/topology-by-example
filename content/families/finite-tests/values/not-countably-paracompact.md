---
property: countably-paracompact
when: [stabilising]
value: false
status: lean
lean: TopologyByExample.FiniteTests.Data.no_countablyParacompact
lean_proof: 'TopologyByExample.FiniteTests.Data.no_countablyParacompact D h_stabilising'
---
Use a bijection with $\omega_1\times\mathbb N$ to colour
$\omega_1$ with countably many colours, each used cofinally. Let
$F_n$ consist of those tips on the sequence whose colour is at
least $n$. These are [closed](../results/tips.md) and decrease
to the empty set.

Suppose their complements had a locally finite open refinement
covering the space. Assign to each member a witnessing index and
let $G_n$ be the union of members with index greater than $n$.
Then $F_n\subseteq G_n$ and local finiteness gives
$\bigcap_n\overline{G_n}=\varnothing$. Yet
[stabilisation](../results/stabilisation.md) puts all sufficiently
late tips in each $\overline{G_n}$. A countable set of bounds
has a common upper bound in $\omega_1$, a contradiction. $\blacksquare$
