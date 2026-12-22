---
name: An upper arm with a generic point is a retract
kind: general
concerns: {properties: [has-generic-point, fixed-point-property]}
status: lean
lean: TopologyByExample.GenericRoot.fixed_of_arm
---
## Statement

For arbitrary spaces $Z,U,V$ form the
[ordinal sum](artinian-ordinal-sum-properties.md)
$E=Z+(U\sqcup V)$ using the description by open sets.
If $V$ has a [generic point](../properties/has-generic-point.md)
and $E$ has the [fixed-point property](../properties/fixed-point-property.md),
then $V$ has the fixed-point property.

## Proof

Send $Z$ and $U$ to a generic point of $V$ and fix $V$ pointwise.
The resulting retraction $r:E\to V$ is continuous. The inverse
image of any nonempty open subset $W$ of $V$ is $Z\cup U\cup W$,
which is open in $E$.

If $g:V\to V$ is continuous, compose $g\circ r$ with the inclusion
into $E$. A fixed point must lie in $V$, where it is a fixed point
of $g$. $\blacksquare$
