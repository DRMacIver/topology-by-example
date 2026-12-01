---
value: false
status: lean
lean: TopologyByExample.GillmanJerisonLambda.not_pathPreconnectedSpace
---
## Proof

The real subspace is open and sequentially closed in Λ. For sequential closedness, suppose a real sequence converged to a nonreal point in $\beta\mathbb R$. It would eventually escape each compact real interval image, so its absolute values would tend to infinity. Extract a subsequence with strictly increasing absolute values. Its even and odd ranges are disjoint closed real sets: a real accumulation point would contradict uniqueness of the ambient limit. Their Stone–Čech hulls are disjoint, yet both would contain that limit, a contradiction.

The inverse image of $\mathbb R$ under a path is therefore both open and closed in $[0,1]$. A path starting at a real point stays in $\mathbb R$. Since Λ has more than continuum many points, it has nonreal points, which cannot be joined to a real point. $\blacksquare$
