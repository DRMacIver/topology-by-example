---
name: 'Consistency of the row bounds hypothesis'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.consistent
---
## Statement

There is a closed first-order sentence of set theory expressing
in the ambient universe of sets the
[row bounds hypothesis](alpha-scheduled-bounds.md), namely the
row bounds principle together with $\mathfrak c\le\aleph_2$.
A countable transitive model of ZFC satisfies this sentence.

## Proof

Conjoin the [sentence for the principle](alpha-bounds-sentence.md)
with the assertion that there is an injection
$\mathcal P(\omega)\to\omega_2$. The latter is first-order since
the power set is specified by the subset relation and an injection
by its graph.

In the ambient universe identify natural numbers with finite ordinals
and labels with the ordinals below $\omega_2$. Finite sets of labels
then correspond exactly to subsets in bijection with some finite
ordinal, with membership preserved. A family $(e_s)_s$ gives the
graph on pairs $(s,k)$ with value $e_s(k)$, and any such graph
recovers the family by fixing the first argument. The same holds
for $g$ and for the functions on pairs $(n,A)$. Thus the graph
quantifiers and inequalities in the first sentence express precisely
the row bounds principle. The second conjunct is equivalent to
$\mathfrak c\le\aleph_2$, since $|\mathcal P(\omega)|=2^{\aleph_0}$.

Both conjuncts hold in the
[same countable transitive model](alpha-bounds-model.md), giving
the assertion. $\blacksquare$
