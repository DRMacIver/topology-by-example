---
property: markov-menger
value: false
when: [polish, uncountable]
status: lean
lean: TopologyByExample.ThinDeletion.no_markov
---
At each inning take the points covered by the Markov response
to every possible open cover at that inning. The resulting sets
must cover the space, or else one could choose a cover at each
turn to miss the same point throughout.

Each of these sets can be covered by finitely many members
of any open cover. Thus each
[meets the nowhere dense Cantor copy in finitely many points](../results/relative.md),
so their union cannot exhaust [the copy](../results/cantor.md). $\blacksquare$
