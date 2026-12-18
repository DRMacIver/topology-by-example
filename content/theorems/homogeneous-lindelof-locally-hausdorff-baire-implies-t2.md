---
name: 'Hausdorffness from homogeneity and the Baire property'
kind: implication
hypotheses: [homogeneous, lindelof, locally-hausdorff, baire]
conclusion: t2
status: lean
lean: TopologyByExample.LocalCharts.hausdorff
cross_ids:
  pi-base: [T000127]
---
## Statement

A homogeneous Lindelöf Baire space that is locally Hausdorff is Hausdorff.

## Proof

Choose a countable cover by open Hausdorff subspaces. For each member $U$,
the union of $U$ and the exterior of $U$ is dense and open. If the space is
nonempty, the Baire property gives a point $p$ common to all these unions.

For $q\ne p$, take a cover member containing $q$. Either $p$ also belongs
to it, so that we can separate the two points within this open subspace,
or $p$ belongs to its exterior. Thus $p$ can be separated from every other
point by disjoint open sets. Homogeneity gives the same conclusion at every point.
$\blacksquare$
