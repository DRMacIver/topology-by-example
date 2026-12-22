---
name: Anticompact Markov Menger spaces are Markov $k$-Menger
kind: implication
hypotheses: [anticompact, markov-menger]
conclusion: markov-k-menger
status: lean
lean: TopologyByExample.CoverGames.markovK_of_anticompact
cross_ids:
  pi-base: [T000726]
---
## Statement

Every [anticompact](../properties/anticompact.md)
[Markov Menger](../properties/markov-menger.md) space is
[Markov $k$-Menger](../properties/markov-k-menger.md).

## Proof

Write the space as an increasing union of
[relatively compact pieces](markov-menger-implies-sigma-relatively-compact.md)
$K_i$, taking finite unions if necessary. Each $K_i$ is covered by finitely
many members of any open cover of the ambient space.

For every $n$ and every $\omega$-cover we can choose finitely many members
so that each $n$-tuple in $K_i$ lies in a single chosen member. For the
empty tuple take any member. For the induction step, at each point $x$
of the space apply the preceding step to the $\omega$-cover consisting
of the members containing $x$. The intersection of the finitely many
choices is an open neighbourhood of $x$. Take finitely many of these
neighbourhoods covering $K_i$ and collect their choices. The first entry
of a tuple belongs to one of the neighbourhoods, and one of its choices
contains all remaining entries as well.

Schedule one turn for each pair $(i,n)$. Every $k$-cover is an $\omega$-cover,
so play the finite selection just described, fixed in advance for each
pair and cover. Every compact set is finite and lies in some $K_i$,
so the turn for that index and its size covers it in one member. $\blacksquare$
