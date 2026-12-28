---
name: Compact-bounded nodec spaces are functionally countable
kind: implication
hypotheses: [nodec, compact-bounded]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.NodecSpace.functionallyCountable
---
## Statement

Every [compact-bounded](../properties/compact-bounded.md)
[nodec](../properties/nodec.md) space is
[functionally countable](../properties/functionally-countable.md).

## Proof

Every compact subspace is [nodec](subspace-nodec.md) and
[Alster](sigma-compact-implies-alster.md), so its
[$G_\delta$ modification is Lindelöf](nodec-alster-imply-lindelof-gdelta-modification.md).
It is therefore
[functionally countable](lindelof-gdelta-modification-implies-functionally-countable.md).
Apply the [compact subspace test](compact-bounded-functionally-countable.md)
for compact-bounded spaces. $\blacksquare$
