---
name: Every space with the cofinite topology is strategically Rothberger
kind: implication
hypotheses: [has-cofinite-topology]
conclusion: strategically-rothberger
status: lean
lean: TopologyByExample.HasCofiniteTopology.strategicallyRothberger
---
## Statement

Every space with the [cofinite topology](../properties/has-cofinite-topology.md)
is [strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

If the space is nonempty, the second player first chooses a nonempty member
of the cover. Only finitely many points remain uncovered. On each subsequent
turn, choose a set from the current cover containing an uncovered point if
there is one. Once all points are covered, choose any member of each cover.
This last rule also handles the empty space. $\blacksquare$
