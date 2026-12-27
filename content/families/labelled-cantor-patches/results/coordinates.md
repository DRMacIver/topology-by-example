---
name: 'Local coordinates'
order: 1
status: lean
lean: TopologyByExample.FibrePatches.System.coordinates
---
## Statement

The code and label maps are continuous and $X$ is Hausdorff.
The cuts form clopen neighbourhood bases. Each patch is compact
and clopen in $X$, and $p$ maps it homeomorphically to a closed
subset of $C$.

## Proof

At any $z\in P_x$, coherence gives a cut at $z$ contained in $P_x$.
Thus each patch is open. The code map is continuous by the definition
of the bases, so each cut is open too. On a patch, labels vary
continuously with the code. Taking a cut inside the patch at each
point gives continuity of $q$ on $X$. The two coordinates separate
points by disjoint neighbourhoods.

The inverse of $p$ on $p[P_x]$ is continuous. At each $p(z)$ with
$z\in P_x$, sufficiently small cylinders cut out the same sets on
$P_x$ as on $P_z$. Since $p[P_x]$ is compact, $P_x$ is compact
and hence closed in $X$. Intersecting with the inverse images of
clopen cylinders gives the assertion about cuts. $\blacksquare$
