---
name: Every branch is a retract of the star
kind: general
concerns:
  operators: [point-star]
status: lean
lean: TopologyByExample.PointStar.leftInverse
---
## Statement

Each branch of a [star of pointed copies](../operators/point-star.md)
$S(X)$ is a retract of $S(X)$.

## Proof

Fix a branch with marked point $p$. Keep every point of that branch
and send all other points to $p$. Preimages of open sets have open traces
on all branches. If a preimage contains any marked point, the open set
contains $p$ and the preimage contains the hub. $\blacksquare$
