---
property: locally-path-connected
value: true
status: lean
when: [sequences]
lean: TopologyByExample.ExceptionWedge.locallyPathConnected
lean_proof: "by subst b; exact TopologyByExample.ExceptionWedge.locallyPathConnected"
---
A basic neighbourhood in the sequence space restricts finitely many
coordinates to intervals and is convex. Use such neighbourhoods
away from $p$, or at $p$ use one in each exceptional arm and
retain the other arms. The pieces meet at $p$ and their union is
path connected. $\blacksquare$
