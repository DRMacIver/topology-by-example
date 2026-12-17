---
property: totally-path-disconnected
value: true
status: lean
when: [uncountable, bernstein]
lean: TopologyByExample.ExceptionWedge.totallyPathDisconnected
lean_proof: "by subst b; exact TopologyByExample.ExceptionWedge.totallyPathDisconnected"
---
Collapsing every arm except a chosen one to $p$ gives a continuous
retraction to that arm. Every path becomes constant under each such
retraction since the arm is totally path disconnected. The
retractions separate points, so the path itself is constant. $\blacksquare$
