---
name: Density of quasi-sober hereditarily Lindelöf spaces
kind: implication
hypotheses: [quasi-sober, hereditarily-lindelof]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.GenericCovers.density
lean_proof: "@TopologyByExample.GenericCovers.density X t h1 h2"
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md)
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space
has [density at most the continuum](../properties/density-at-most-c.md).

## Proof

Taking every $U_x=X$ in the
[point closure cover](quasi-sober-hereditarily-lindelof-point-closures.md)
gives at most $\mathfrak c$ points whose closures cover $X$. These
points form a dense set. $\blacksquare$
