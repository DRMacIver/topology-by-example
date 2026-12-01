---
name: Closed finite-stage embeddings
status: lean
lean: TopologyByExample.MisraSparse.EnumeratedLimit.closed_stage
---
## Statement

For every $n\in\mathbb N$, the canonical map $j_n:X_n\to X_\omega$ is a closed embedding.

## Proof

For an open subset $U$ of a stage, its *tail extension* retains $U$ and, in each newly attached copy, includes an apex precisely when its attachment point belongs to $U$. For each included apex, include all cells on its sheet with row index greater than $0$. These choices give an open subset of the next quotient with old-stage trace exactly $U$. Disjoint old subsets have disjoint tail extensions.

Iterate this extension to later stages, with earlier traces obtained by inverse images under the bonding maps. The traces match and descend to an open limit subset having exactly the prescribed trace on $X_n$. Singleton complements distinguish the images of distinct points, proving injectivity and the induced topology.

The trace of $j_n(X_n)$ on an earlier stage is the whole stage. On a later stage it is the closed image of the finite composite of bonding maps. These closed traces prove that $j_n(X_n)$ is closed in the quotient topology. $\blacksquare$
