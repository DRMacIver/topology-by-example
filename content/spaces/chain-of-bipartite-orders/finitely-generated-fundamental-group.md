---
value: false
status: lean
lean: TopologyByExample.BipartiteChain.not_finitelyGenerated
---
For each $n$ retract onto the [pseudocircle](../pseudocircle/index.md)
on $a_{n,0},a_{n,1},b_n,b_{n+1}$. Send the remaining lower points
to $a_{n,1}$ and the remaining upper points to $b_{n+1}$. This
preserves order and hence is continuous. The induced map on
fundamental groups at $b_0$ is surjective. Indeed, choose a
[path](path-connected.md) from $b_0$ into the pseudocircle. The
retraction fixes every loop in that subspace, so conjugating such
loops by the chosen path gives all classes after retraction and
change of basepoint. The target is [infinite cyclic](../pseudocircle/results/fundamental-group.md).

Every loop has compact image. Since each point has a finite open
[neighbourhood](locally-finite-base.md), this image is finite.
Given finitely many loops at $b_0$, take $n$ with $b_n$ outside
all their images. Their retractions miss $b_n$, which has no
other preimage. The remaining three points have a greatest element
$b_{n+1}$ and form a contractible subspace. Thus this retraction
kills every one of the given loops, so they cannot generate. $\blacksquare$
