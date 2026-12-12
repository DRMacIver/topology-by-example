---
name: Weakly locally compact R₁ spaces are strongly Choquet
kind: implication
hypotheses:
- weakly-locally-compact
- r1
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.StronglyChoquetSpace.weak
cross_ids:
  pi-base:
  - T000680
---
## Statement

Weakly locally compact R₁ spaces are strongly Choquet.

## Proof

Such spaces are regular and locally compact. Choose closed compact neighbourhoods $K_n$ of $x_n$ inside $U_n$ and reply with their interiors. They form a decreasing sequence of nonempty closed sets in the compact space $K_0$, so their intersection is nonempty. $\blacksquare$
