---
name: 'Stationarity of the ordinals of countable cofinality'
kind: general
status: lean
lean: TopologyByExample.LadderSystems.limits_stationary
---
## Statement

In an ordinal $\Gamma$ of uncountable cofinality the ordinals of
countable cofinality form a stationary set.

## Proof

Take a closed unbounded set $C\subseteq\Gamma$.
Choose a strictly increasing sequence in $C$.
Its supremum is below $\Gamma$ by uncountable cofinality, and
belongs to $C$ by closedness. This supremum has countable cofinality. $\blacksquare$
