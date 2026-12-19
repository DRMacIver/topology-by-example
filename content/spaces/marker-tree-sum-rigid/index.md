---
name: "Rigid marked dispersion tree over the sum of the finite-coordinate sections of the Rubin–Schori–Walsh–Pol space"
aliases: []
construction: base
lean:
  type: "TopologyByExample.MarkerSum.MarkerRigidSum"
  module: TopologyByExample.Spaces.MarkerSum
---
## Definition

Let $Z$ be the topological sum, over $n \ge 1$, of the sections of the Rubin–Schori–Walsh–Pol space with all coordinates beyond the first $n$ equal to zero, embedded as a bounded closed subset of a $G_\delta$ set in $\ell^\infty$. Build a tree of pieces indexed by finite sequences of natural numbers: the root piece is the copy of $Z$, and every other node $\mu$ carries a copy $P_m$ of a fixed construction of size $m = m(\mu) \ge 2$, injective in $\mu$. The piece $P_m$ is complete Erdős space wedged at its origin with a bridge of floors (copies of complete Erdős space) whose far parts converge to $m - 1$ ends; the origin and the ends form an $m$-point set $R_m$ that no clopen set of $P_m$ splits, of diameter at most $2/m$, while all other pairs of points of $P_m$ are split by clopen sets. Children of each piece are attached along an injective sequence avoiding $R_m$ whose tails are dense in the piece. The railway tree $W$ is the set of points of $\ell^1$ over the nodes, with values in the pieces, that pass along a branch through the attachment points. The space is $W$ together with a point at infinity $p$, obtained by mapping $x$ to $\bigl(h(x)^2 x, h(x)\bigr)$ with $h(x) = (1 + \lVert x\rVert)^{-1}$ and adjoining the origin.
