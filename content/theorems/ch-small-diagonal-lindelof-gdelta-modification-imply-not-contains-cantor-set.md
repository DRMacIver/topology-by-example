---
name: Small diagonals, Lindelöf modifications and Cantor copies under CH
kind: implication
axioms: [ch]
hypotheses: [small-diagonal, lindelof-gdelta-modification]
conclusion: ~contains-cantor-set
status: lean
lean: TopologyByExample.SmallDiagonal.no_cantor_of_lindelofGDelta
---
## Statement

Assume [CH](../axioms/ch.md). A space with a
[small diagonal](../properties/small-diagonal.md) and a
[Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md)
contains [no copy of the Cantor set](../properties/contains-cantor-set.md).

## Proof

Cantor space has a countable base, hence at most $2^{\aleph_0}=\aleph_1$
open sets. Since it is uncountable, the
[bound on neighbourhood traces](small-diagonal-lindelof-modification-traces.md)
rules out even a continuous injection. $\blacksquare$
