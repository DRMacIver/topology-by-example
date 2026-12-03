---
value: false
status: lean
lean: TopologyByExample.CompleteErdos.not_sigmaCompactSpace
---
## Proof

Every [compact subset of $E_c$ has empty interior](results/compact-interior.md), and is closed because $E_c$ is Hausdorff. A countable cover of $E_c$ by compact subsets would therefore express $E_c$ as a countable union of nowhere dense closed sets, contradicting the Baire category theorem because $E_c$ is nonempty and [completely metrizable](completely-metrizable.md). $\blacksquare$
