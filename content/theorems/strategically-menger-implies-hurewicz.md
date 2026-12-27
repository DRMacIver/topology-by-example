---
name: A Menger strategy gives eventual coverage
kind: implication
hypotheses: [strategically-menger]
conclusion: hurewicz
status: lean
lean: TopologyByExample.SelectionPrinciples.Hurewicz.of_strategicallyMenger
---
## Statement

Every [strategically Menger](../properties/strategically-menger.md)
space is [Hurewicz](../properties/hurewicz.md).

## Proof

Fix a winning strategy for the second player and a sequence of open
covers $\mathcal U_n$. For each $n$ consider every subsequence of the first
$n$ covers, including the empty one. For each such history, play
$\mathcal U_n$ next and collect the strategy's response. Their union
is a finite subfamily of $\mathcal U_n$.

If a point were missed in infinitely many rounds, present just those
covers, in order, to the strategy. At each round its response is
included in the family collected for that cover. It therefore misses
the point throughout this play, a contradiction. Thus the selections
give [eventual coverage](hurewicz-indexed-selections.md). $\blacksquare$
