---
value: false
status: lean
lean: TopologyByExample.CompleteErdos.not_sigmaCompactSpace
---
## Proof

Every [compact subset has empty interior](results/compact-interior.md), and is closed because $E_c$ is Hausdorff. A countable compact cover would express $E_c$ as a countable union of nowhere dense sets. This contradicts the Baire theorem, since $E_c$ is nonempty and completely metrizable. $\blacksquare$
