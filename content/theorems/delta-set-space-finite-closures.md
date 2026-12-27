---
name: "Point closures in $\\Delta$-spaces"
kind: general
concerns: {properties: [delta-set-space]}
status: lean
lean: TopologyByExample.DeltaSetSpace.finite_closure
---
## Statement

Every singleton in a [$\Delta$-space](../properties/delta-set-space.md) has finite closure.

## Proof

If $\overline{\{x\}}$ were infinite, some map $f:X\to\mathbb N$
would be unbounded on it. Take a
[majorant](delta-set-space-majorants.md) $g$ with closed sublevel
sets. Then $\{y:g(y)\le g(x)\}$ contains $x$ and is closed,
so it bounds $f$ on $\overline{\{x\}}$, a contradiction. $\blacksquare$
