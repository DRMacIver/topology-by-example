---
property: gdelta-diagonal
when: [hausdorff, completely-regular, developable, incomplete, adapted]
value: false
status: lean
lean: TopologyByExample.EscapingTraces.Data.not_diagonal
lean_proof: 'TopologyByExample.EscapingTraces.Data.not_diagonal M h_adapted h_incomplete'
---
A $G_\delta$ diagonal would make $Y$
[Čech complete](../results/cech-complete.md), contrary to
[the obstruction from $X$](not-cech-complete.md). $\blacksquare$
