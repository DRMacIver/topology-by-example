---
name: A hyperconnected space with a closed point but no focal point cannot be pseudonormal
kind: implication
hypotheses:
- hyperconnected
- ~has-focal-point
- has-closed-point
conclusion: ~pseudonormal
status: lean
lean: TopologyByExample.PseudonormalSpace.not_of_hyperconnected
cross_ids:
  pi-base:
  - T000679
---
## Statement

A hyperconnected space with a closed point but no focal point cannot be pseudonormal.

## Proof

Let $x$ be a closed point. Since it is not focal, there is a point $y$ with $x\notin\overline{\{y\}}$. Now $\{x\}$ and $\overline{\{y\}}$ are disjoint closed sets, the first countable. Hyperconnectedness precludes disjoint open neighbourhoods. $\blacksquare$
