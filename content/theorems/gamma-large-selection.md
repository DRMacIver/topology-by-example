---
name: 'Single selections from gamma covers with large output'
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.sOne_gamma_large_iff
references:
  - source: tsaban-2011-selection-survey
    locator: §2, Figure 1
---
## Statement

For any space $X$, the [single selection](selection-principles.md)
principles $S_1(\Gamma,\mathcal O)$ and $S_1(\Gamma,\Lambda)$
are equivalent. Here $\Lambda$ denotes
[large open covers](large-cover-thinning.md).

## Proof

A large cover covers the space. In the other direction thin each
$\gamma$-cover to countably many distinct members. List their union
and delete the first $n$ sets in this list from the $n$-th cover.
The remaining families are still $\gamma$-covers. Partition the
indices into infinitely many infinite blocks and use
$S_1(\Gamma,\mathcal O)$ on each. Every point belongs to a
selected member in every block. Each set occurs in only finitely
many blocks, so the selection is large. $\blacksquare$
