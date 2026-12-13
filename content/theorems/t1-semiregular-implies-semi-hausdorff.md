---
name: Semiregular T₁ spaces are semi-Hausdorff
kind: implication
hypotheses:
- t1
- semiregular
conclusion: semi-hausdorff
status: lean
lean: TopologyByExample.SemiHausdorffSpace.of_semiregular
cross_ids:
  pi-base:
  - T000421
---
## Statement

Semiregular T₁ spaces are semi-Hausdorff.

## Proof

For $x\ne y$, choose a regular open neighbourhood of $x$ inside the open complement of $\{y\}$. $\blacksquare$
