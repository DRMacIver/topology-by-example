---
value: true
status: lean
lean: TopologyByExample.OpenProblemSpacesMainClosures.completeQBranchingTree_locallyPathConnected
---
Every open metric ball $B(x, r)$ in the completed tree is path connected. Given $y \in B(x, r)$ with $y \ne x$, let $n$ be the least depth at which $x$ and $y$ differ. Retracting $y$ continuously along its branch to depth $n$ keeps all coordinates of depth at most $n$ fixed and shrinks higher-depth coordinates toward $0$, never increasing the supremum-norm distance to $x$. At depth $n$, the truncated points $y'$ and $x'$ agree on all shallower coordinates and are joined within $B(x, r)$ by one or two affine edge segments at depth $n$. Finally, ascending from $x'$ to $x$ along $x$'s branch stays inside $B(x, r)$ for the same reason. Thus open balls form a neighbourhood base of path-connected sets, and the space is [locally path connected](../../properties/locally-path-connected.md). $\blacksquare$
