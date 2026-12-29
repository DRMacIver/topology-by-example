---
name: Finite intersections in a closed cover of a space with the fixed-point property
kind: general
concerns: {properties: [fixed-point-property, path-connected, normal, t1]}
status: lean
lean: TopologyByExample.FixedPointProperty.subsingleton_inter
---
## Statement

Let $X$ be a [normal](../properties/normal.md)
[$T_1$](../properties/t1.md) space with the
[fixed-point property](../properties/fixed-point-property.md).
Suppose that $X=A\cup B$ with $A,B$ nonempty, closed and
[path connected](../properties/path-connected.md).
If $A\cap B$ is finite, it has at most one point.

## Proof

Suppose $x,y$ are distinct points in the intersection. Choose paths
$a$ in $A$ and $b$ in $B$ from $y$ to $x$. The two sets $\{x\}$
and $(A\cap B)\setminus\{x\}$ are disjoint and closed. By [Urysohn's
lemma](urysohns-lemma.md) there is a continuous $t\colon X\to[0,1]$ equal to zero on the
first and one on the second.

Define a self-map of $X$ by $b\circ t$ on $A$ and $a\circ t$ on $B$.
On the intersection both prescriptions send $x$ to $y$ and every
other point to $x$, so the map is continuous. Any fixed point would
belong to the intersection, where none of the points is fixed.
$\blacksquare$
