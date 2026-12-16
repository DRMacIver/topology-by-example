---
name: A countable power has density at most continuum iff the space does
kind: transfer
operator: countable-power
rule: iff-all
property: density-at-most-c
status: lean
lean: TopologyByExample.SmallDensity.countablePower
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has [density at most continuum](../properties/density-at-most-c.md) if and only if $X$ does.

## Proof

*From the space to the power.* If $D$ is dense in $X$ and $|D|\leq\mathfrak c$,
then $|D^{\mathbb N}|\leq\mathfrak c^{\aleph_0}=\mathfrak c$.
Each nonempty basic open set in the power meets $D^{\mathbb N}$, since we can
choose a point of $D$ in each of the finitely many prescribed nonempty open
sets and take a fixed point of $D$ elsewhere. If $X$ is empty the power
is empty and the density claim is immediate.

*From the power to the space.* Projection onto the first coordinate is
a continuous surjection, as constant sequences show. The image of a dense
set of size at most $\mathfrak c$ is dense and has size at most $\mathfrak c$. $\blacksquare$
