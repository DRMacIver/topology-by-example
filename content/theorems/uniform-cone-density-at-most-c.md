---
name: The uniform-height cone has density at most continuum iff its base does
kind: transfer
operator: uniform-cone
rule: iff-all
property: density-at-most-c
status: lean
lean: TopologyByExample.SmallDensity.uniformCone
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ has
[density at most continuum](../properties/density-at-most-c.md) if and only if $X$ does.

## Proof

*From the base to the cone.* Let $D$ be dense in $X$ with $|D|\leq\mathfrak c$.
The set $D\times(0,1]$ is dense in the open cylinder $X\times(0,1]$, and has
size at most $\mathfrak c\cdot\mathfrak c=\mathfrak c$. Adding the apex
makes it dense in the cone and preserves the bound.

*From the cone to the base.* The trace on the open cylinder of a dense set
of size at most $\mathfrak c$ is dense there. Its projection onto $X$
is dense because the projection is a continuous surjection, and still has
size at most $\mathfrak c$. $\blacksquare$
