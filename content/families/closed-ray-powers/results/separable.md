---
name: 'Separable powers and cofinality'
order: 8
status: lean
lean: TopologyByExample.RayPowers.separable_iff
---
## Statement

The power $X$ is [separable](../../../properties/separable.md)
if and only if $A$ has a countable cofinal subset.

## Proof

*A countable cofinal subset.* The constant functions at values
in this subset are dense. Indeed, a [basic open set](cylinders.md)
only prescribes finitely many lower bounds, and a single element of
the cofinal subset can meet them all.

*Separability gives cofinality.* Project a countable dense subset
onto one coordinate. The image meets every ray $[a,\to)$ since its
preimage is nonempty and open. $\blacksquare$
