---
name: 'Compact point closures from countable metacompactness and meta-Lindelöfness'
kind: implication
hypotheses: [countably-metacompact, meta-lindelof]
conclusion: compact-point-closures
status: lean
lean: TopologyByExample.isCompact_closure_singleton_of_meta_countablyMetacompact
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space has
[compact point closures](../properties/compact-point-closures.md).

## Proof

Cover $K=\overline{\{x\}}$ by open sets in $X$ and add $X\setminus K$.
Take a point-countable open refinement covering $X$. Each member
meeting $K$ contains $x$, so these members form a countable cover
of $K$. Adjoin $X\setminus K$ again and apply countable metacompactness.
Now the same argument gives only finitely many members meeting $K$.
Tracing them back to the original cover gives a finite subcover. $\blacksquare$
