---
name: Hausdorff spaces are semi-Hausdorff
kind: implication
hypotheses:
- t2
conclusion: semi-hausdorff
status: lean
lean: TopologyByExample.SemiHausdorffSpace.of_t2
cross_ids:
  pi-base:
  - T000420
---
## Statement

Hausdorff spaces are semi-Hausdorff.

## Proof

Choose disjoint open neighbourhoods $U,V$ of distinct points $x,y$. Then $x\in\operatorname{int}\overline U$ and $y\notin\overline U$. The set $\operatorname{int}\overline U$ is regular open, since its closure is $\overline U$. $\blacksquare$
