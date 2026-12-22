---
name: Fixed points on two arms above a space with a focal point
kind: general
concerns: {properties: [fixed-point-property, has-focal-point]}
status: lean
lean: TopologyByExample.GenericRoot.fixed
---
## Statement

Suppose $Z$, $U$ and $V$ are spaces with the
[fixed-point property](../properties/fixed-point-property.md)
and $Z$ has a [focal point](../properties/has-focal-point.md).
Then the [ordinal sum](artinian-ordinal-sum-properties.md)
$Z+(U\sqcup V)$ has the fixed-point property, using the
description by open sets for arbitrary spaces.

## Proof

Retract the sum onto $Z$ by mapping the two arms to a focal point
of $Z$. This is continuous since an open set in $Z$ containing
the focal point must contain all of $Z$.

Given a continuous self-map $f$ of the sum, restrict it to $Z$
and follow it by the retraction. Let $z$ be a fixed point of
the resulting map. If $f(z)\in Z$, then $f(z)=z$. Otherwise $f(z)$
lies in one of the arms. Every point of that arm belongs to the
closure of $z$, so its image belongs to the closure of $f(z)$.
As the arm is closed, $f$ maps it to itself, giving a fixed point
there. $\blacksquare$
