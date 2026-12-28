---
name: 'A strong Choquet strategy using countable tests'
order: 14
status: lean
lean: TopologyByExample.RankedP.choquet_of_countable
---
## Statement

Let $\mathcal F$ be a family of subsets of $W$ containing all
countable subsets. Give it the topology of agreement on countable
sets. Then $\mathcal F$ is strongly Choquet.

## Proof

At each turn respond with a basic neighbourhood of the named
point inside the given neighbourhood. The responses are nested.
Their tests cannot give contradictory answers on any coordinate,
since any two responses intersect. The union of all required
positive coordinates is countable, hence a point of $\mathcal F$.
It lies in every response. $\blacksquare$
