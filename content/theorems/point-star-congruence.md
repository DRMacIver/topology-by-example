---
name: Homeomorphisms of stars of pointed copies
kind: general
concerns:
  operators: [point-star]
status: lean
lean: TopologyByExample.PointStar.congr
---
## Statement

Every homeomorphism $f:X\to Y$ induces a homeomorphism of their
[stars of pointed copies](../operators/point-star.md).

## Proof

Send hub to hub and use $f$ to carry branch $(n,p)$ to branch
$(n,f(p))$. The map preserves marked points and open traces in both
directions. $\blacksquare$
