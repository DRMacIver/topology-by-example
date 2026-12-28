---
name: Alster spaces with a $G_\delta$-diagonal are σ-compact
kind: implication
hypotheses: [alster, gdelta-diagonal]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.Alster.sigmaCompact_of_diagonal
---
## Statement

Every [Alster](../properties/alster.md) space with a
[$G_\delta$-diagonal](../properties/gdelta-diagonal.md) is
[σ-compact](../properties/sigma-compact.md).

## Proof

An Alster space is Lindelöf, since any open cover covers each compact
set by finitely many members. Thus [every compact subset is a
$G_\delta$](lindelof-gdelta-diagonal-compact-subsets.md). The
[compact $G_\delta$ test](alster-compact-gdelta-implies-sigma-compact.md)
now gives σ-compactness. $\blacksquare$
