---
name: Compact Hausdorff images meet finitely many levels
order: 3
status: lean
lean: TopologyByExample.EvaluationLevels.finite_ranks
---
## Statement

Every continuous image of a compact Hausdorff space in the
[space of evaluation levels](../index.md) meets only finitely many
levels.

## Proof

By induction on $\alpha$ the image meets only finitely many
levels up to and including $\alpha$. This is immediate at zero
and at successors. At a limit the [gap below it](gap.md) leaves
only a bounded earlier segment and the limit level itself.
If the image met infinitely many levels one could choose countably
many of them. Their ranks would be bounded below $\omega_1$,
a contradiction. $\blacksquare$
