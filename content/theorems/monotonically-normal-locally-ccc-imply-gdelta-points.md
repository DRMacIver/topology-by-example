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

Choose an open neighbourhood satisfying the countable chain condition.
Monotone normality passes to subspaces, so this neighbourhood is
[hereditarily Lindelöf](monotonically-normal-countable-chain-condition-imply-hereditarily-lindelof.md)
and regular, hence
[perfectly normal](regular-hereditarily-lindelof-implies-perfectly-normal.md).
The singleton of the given point is closed, so it is a countable
intersection of relatively open sets. These sets are also open in the
whole space. $\blacksquare$
