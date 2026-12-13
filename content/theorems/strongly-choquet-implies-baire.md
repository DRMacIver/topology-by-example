---
name: Strongly Choquet spaces are Baire
kind: implication
hypotheses:
- strongly-choquet
conclusion: baire
status: lean
lean: TopologyByExample.StronglyChoquetSpace.baire
cross_ids:
  pi-base:
  - T000135
---
## Statement

Strongly Choquet spaces are Baire.

## Proof

Given dense open sets $D_n$ and a nonempty open set $U$, play against a winning strategy. Start inside $U\cap D_0$, and at round $n+1$ mark a point in $V_n\cap D_{n+1}$ and play that open set. A point in the intersection belongs to $U$ and every $D_n$. $\blacksquare$
