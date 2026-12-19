---
name: 'A Rothberger strategy for Toronto spaces of size $\aleph_1$ without isolated points'
kind: implication
hypotheses: [toronto, cardinality-aleph-one, ~has-isolated-point]
conclusion: strategically-rothberger
status: lean
lean: TopologyByExample.TorontoCovers.strategicallyRothberger
---
## Statement

Every [Toronto space](../properties/toronto.md) of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) without
[isolated points](../properties/has-isolated-point.md) is
[strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

On the first turn, select a nonempty member $U$ of the given open cover.
Its complement is [countable](toronto-aleph-one-cocountable.md).
List the points of this complement, taking a finite list if it is finite.
On each subsequent turn select a member of the current cover containing
the next point on the list. Once the list is exhausted, any choice will do.
The selections cover $U$ on the first turn and reach every remaining
point in finitely many turns. $\blacksquare$
