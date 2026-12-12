---
name: Čech-complete spaces are strongly Choquet
kind: implication
hypotheses:
- cech-complete
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.StronglyChoquetSpace.cech
cross_ids:
  pi-base:
  - T000645
---
## Statement

Čech-complete spaces are strongly Choquet.

## Proof

Use the [complete neighbourhood covers](../properties/cech-complete.md) $B_n(x)$. By regularity choose a closed neighbourhood $K_n$ of $x_n$ inside $U_n\cap B_n(x_n)$ and reply with its interior. An ultrafilter extending the tail filter of the marked sequence contains every $K_n$ and hence every $B_n(x_n)$. By completeness it converges. Its limit lies in every $K_n$ by closedness. $\blacksquare$
