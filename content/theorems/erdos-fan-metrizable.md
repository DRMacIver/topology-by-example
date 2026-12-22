---
name: Erdős fans are metrizable
kind: transfer
operator: erdos-fan
clauses: [[result.metrizable]]
status: lean
lean: instance
---
## Statement

Every [Erdős fan](../operators/erdos-fan.md) is [metrizable](../properties/metrizable.md).

## Proof

The distance $D$ is the shorter of the direct distance in the product and
the sum of the distances to the tip. For the triangle inequality, if both
legs are direct, use the product triangle inequality. If either leg goes
through the tip, the length is at least the sum of the distances of the
endpoints to the tip, since $|t(u)-t(v)|\le d(u,v)$.
Two representatives have distance zero exactly when they coincide or
both lie over $p$. Thus $D$ gives a metric after identification.

Since $D\le d$, the map $q$ is continuous. For $t(u)>0$ and $0<r<t(u)$,
the inverse image of the $D$-ball of radius $r$ about $q(u)$ is precisely
the $d$-ball of radius $r$ about $u$. Thus $q$ restricts to a homeomorphism
off the identified fibre. $\blacksquare$
