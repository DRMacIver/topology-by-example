---
value: false
status: lean
lean: TopologyByExample.SpecialLuzinSpace.not_sigmaCompactSpace
lean_proof: TopologyByExample.SpecialLuzinSpace.not_sigmaCompactSpace required_pos_ch
---
Every compact subset $K$ of $G = \mathbb{Z}^{\mathbb{N}}$ is closed (since $G$ is Hausdorff) and has empty interior in $G$: any nonempty basic cylinder fixes only finitely many coordinates and leaves all remaining coordinates unrestricted, whereas the projection of $K$ onto any discrete factor $\mathbb{Z}$ is compact and hence finite. Thus every compact subset of $G$ is closed and nowhere dense. By the [Luzin property](results/construction.md), every compact subset of $L$ is countable. A countable union of compact subsets is therefore countable and cannot cover the uncountable set $L$, so $L$ is not σ-compact. $\blacksquare$
