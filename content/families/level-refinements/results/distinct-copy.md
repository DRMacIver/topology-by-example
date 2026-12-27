---
name: An open copy with distinct principal heights
order: 10
when: [unbounded-principals]
status: lean
lean: TopologyByExample.LevelRefinement.Beta.distinct_copy
---
## Statement

If the principal heights are unbounded, $X_h$ contains an open copy
of a level refinement $X_k$ in which all principal heights are distinct.

## Proof

Choose an injection $q:\mathbb N\to\mathbb N$ so that the values
$h(\widehat{q(n)})$ are pairwise distinct. This is possible by choosing
a fresh height at each step. Define
$$
q_*(u)=\{A\subseteq\mathbb N\mid q^{-1}[A]\in u\}.
$$
This ultrafilter map is continuous on $\beta\mathbb N$ because the
preimage of $\widehat A$ is $\widehat{q^{-1}[A]}$.

A left inverse $r$ of $q$ gives a continuous left inverse $r_*$ of
$q_*$. The image of $q_*$ is the ordinary clopen $\widehat{q[\mathbb N]}$.
Indeed each image ultrafilter contains $q[\mathbb N]$, and for any
ultrafilter containing that set the map $q\circ r$ agrees with the
identity on a member of the ultrafilter, so $q_*\circ r_*$ fixes it.
Hence $q_*$ is an open embedding in the ordinary topology.

Take $k=h\circ q_*$. The map $q_*$ carries $\hat n$ to
$\widehat{q(n)}$, so $k$ has distinct principal heights. The
[open embedding lifts to the refinements](../../../theorems/level-ideal-open-embedding.md).
$\blacksquare$
