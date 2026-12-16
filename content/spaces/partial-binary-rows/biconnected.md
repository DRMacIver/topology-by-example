---
value: true
status: lean
lean: TopologyByExample.SeparableLevels.biconnected
---
The whole space is [connected](results/connected-tails.md). We show that
any two nondegenerate connected subsets must meet. Fix one such subset $S$.

*The levels of $S$ are unbounded.* Otherwise every sufficiently high
coordinate would be defined throughout $S$ and hence constant on $S$,
since its two values give disjoint open sets. Two points from distinct
row labels $u,v$ differ on the coordinate for $(u,v)$ at every
sufficiently high level, beyond all their finite changes. Thus all
points of $S$ would come from one label. The only way such points can
differ is by changes strictly above their common level, where again
the bits are defined throughout $S$. This contradicts nondegeneracy.

*Reaching a boundary.* Suppose a point of $S$ has a bit equal to $1$
at level $m$ and realises some finite prescription strictly above $m$.
Then $S$ contains a boundary point at $m$ realising that higher
prescription. Indeed, the basic open set prescribing the bit and the
higher values meets $S$ and misses all levels above $m$. Its boundary
lies among the stated boundary points. At lower levels all the
prescribed bits are defined, and any disagreement gives an open
neighbourhood disjoint from the basic open set. At higher levels the
bit at $m$ is zero. At $m$ a point on the boundary must have that bit
undefined and agree on the higher bits. Connectedness therefore gives
the claim.

*Realising all sufficiently high prescriptions.* Fix $x\in S$ with row
label $u$. At every sufficiently high level its bit for $(u,u)$ is
$1$. Choose a block $a$ entirely above this threshold. By the boundary
argument, for every $n$ there is a point of $S$ obtained from $r_{a,n}$
at level $(a,n+1)$. These chosen points together change only countably
many bits. Above a block bounding all these changes and block $a$, the
chosen points realise every finite prescription by independence of the
columns of the matrix of the $r_{a,n}$.

*Intersecting two connected subsets.* Let $T$ be a second nondegenerate
connected subset. Choose a level $m=(b,0)$ sufficiently high for both
$S$ and $T$ to realise every finite prescription at or above $m$.
Prescribe an arbitrary finite pattern strictly above $m$ and one bit
equal to $1$ at $m$. The boundary argument shows that each set meets
the boundary points at $m$ in rows realising the given higher pattern.
Thus both sets of rows realise every finite pattern in the boundary
matrix at $m$. By maximal independence they intersect. $\blacksquare$
