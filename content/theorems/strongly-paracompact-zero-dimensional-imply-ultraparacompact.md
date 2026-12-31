---
name: Strongly paracompact zero-dimensional spaces are ultraparacompact
kind: implication
hypotheses: [strongly-paracompact, zero-dimensional]
conclusion: ultraparacompact
status: lean
lean: TopologyByExample.UltraparacompactSpace.of_stronglyParacompact_zeroDimensional
---
## Statement

Every [strongly paracompact](../properties/strongly-paracompact.md)
[zero-dimensional](../properties/zero-dimensional.md) space is
[ultraparacompact](../properties/ultraparacompact.md).

## Proof

Refine the given open cover by a cover of clopen sets, then refine
the latter by a star-finite open cover $\mathcal V$. For each
$V\in\mathcal V$ choose a clopen set $C_V$ from the first refinement
containing $V$.

Join two members of $\mathcal V$ by an edge when they meet. From a
given member only finitely many others can be reached in at most
$n$ steps, by induction on $n$. Each component of the graph is
therefore countable. The unions of the members in each component
are open and pairwise disjoint, and they cover the space.

On each such union $W$, enumerate the corresponding clopen sets
$C_V$ as $C_n$, allowing repetitions. The sets
$$
(W\cap C_n)\setminus\bigcup_{j<n}C_j
$$
are open, pairwise disjoint and cover $W$. Taking these sets for all
components gives the required refinement. $\blacksquare$
