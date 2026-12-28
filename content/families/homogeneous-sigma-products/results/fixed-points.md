---
name: 'The fixed-point criterion'
status: lean
lean: TopologyByExample.HomogeneousSigma.fixed_iff
order: 8
when: [separable]
---
## Statement

Suppose $X$ is separable. Then $S(X,I)$ has the
[fixed-point property](../../../properties/fixed-point-property.md)
if and only if $X^{\mathbb N}$ does.

## Proof

*From the countable power.* Every countable power $X^C$ is a retract
of $X^{\mathbb N}$ by restriction to a copy of $C$ in $\mathbb N$
and extension using a fixed value. A retract inherits the fixed-point
property, since a self-map composed with the retraction and inclusion
has all its fixed points in the retract. For a self-map of $S(X,I)$,
take an [invariant countable sector](invariance.md) and find a fixed
point of the restriction there.

*To the countable power.* Choose a countably infinite set of
coordinates. Its [sector](sectors.md) is a retract homeomorphic to
$X^{\mathbb N}$. $\blacksquare$
