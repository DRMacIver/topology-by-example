---
name: 'Freedom to prescribe a height outside a countable set'
order: 40
status: lean
lean: TopologyByExample.JonesAdditive.countable_exceptions
---
## Statement

For a countable solvable [system of laws](linear-laws.md), all but
countably many $a\in\mathbb R$ have the following property. For
every $c\in\mathbb R$ there is a solution $f$ with $f(a)=c$.

## Proof

Fix a solution $f_0$. For each finite [schema](linear-laws.md) with
a place for a further law, let $S$ be the set of tuples $z$ satisfying
the old coordinate conditions alone. For each coordinate $i$ exclude
the values of $z_i$ attained at points of $S$ where every
[analytic tangent vector](../../../theorems/countable-analytic-critical-values.md)
to $S$ has $i$th component zero. The same vanishing holds for
tangents to the set of those points. Hence the excluded values
are countable by the [critical value theorem](../../../theorems/countable-analytic-critical-values.md).
There are only countably many schemata and coordinates.

Take $a$ outside all these exclusions. If prescribing $(a,c)$
destroys solvability, take an [obstruction](linear-laws.md) with
distinct inputs. It uses the further law since $f_0$ satisfies all
old laws. Every occurrence of the further law must use the same
input $z_i=a$. Choose an analytic tangent vector $w$ to $S$ there
with $w_i\ne0$.

All old coordinate equations are analytic. Their differentials
applied to $w$ vanish and are exactly the linear parts of their
height equations evaluated at $w$. Thus
$$
v_j=f_0(z_j)+\frac{c-f_0(a)}{w_i}w_j
$$
still satisfies every old height equation in the schema, and
$v_i=c$. The sum of residuals in the obstruction would give
$0=1$. $\blacksquare$
