---
name: 'Locally ccc monotonically normal spaces have Gδ points'
kind: implication
hypotheses: [monotonically-normal, locally-ccc]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.MonotoneContraction.gdelta
---
## Statement

Every [locally ccc](../properties/locally-ccc.md)
[monotonically normal](../properties/monotonically-normal.md) space has
[$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Choose a neighbourhood of the given point satisfying the countable
chain condition. Its interior satisfies the condition too, since a
disjoint family of open subsets of the interior is also one in the
neighbourhood. Work in this open neighbourhood.
Monotone normality passes to subspaces, so this neighbourhood is
[hereditarily Lindelöf](monotonically-normal-countable-chain-condition-imply-hereditarily-lindelof.md)
and regular, hence
[perfectly normal](regular-hereditarily-lindelof-implies-perfectly-normal.md).
The singleton of the given point is closed, so it is a countable
intersection of relatively open sets. These sets are also open in the
whole space. $\blacksquare$
