---
name: 'Extremally disconnected T₁ nodec spaces of countable π-character are Pytkeev exactly when the isolated points form a closed set'
kind: general
concerns:
  properties: [t1, nodec, extremally-disconnected, countable-pi-character, pytkeev, reznichenko]
status: lean
lean: TopologyByExample.RigidTraces.pytkeev_tests
---
## Statement

Let $X$ be a [$T_1$](../properties/t1.md)
[extremally disconnected](../properties/extremally-disconnected.md)
[nodec](../properties/nodec.md) space of
[countable π-character](../properties/countable-pi-character.md).
The following are equivalent.

1. $X$ has the [Pytkeev property](../properties/pytkeev.md).
2. $X$ has the [Reznichenko property](../properties/reznichenko.md).
3. The set of isolated points is closed.

## Proof

The [Pytkeev property implies the Reznichenko property](pytkeev-implies-reznichenko.md).
[Extremally disconnected spaces are F-spaces](extremally-disconnected-implies-f-space.md),
and in an F-space the Reznichenko property
[forces every set of isolated points to be closed](f-space-reznichenko-isolated.md).

Assume the isolated points form a closed set $I$. Given
$x\in\overline A\setminus A$, the
[boundary argument](nodec-countable-pi-weight-crowded-t1-imply-pytkeev.md)
puts $x$ in the closure of $\operatorname{int}\overline A$.
An isolated point of $\overline A$ lies in $A$, so $x\notin I$. As $I$
is closed, $x$ is also in the closure of the open set
$W=(\operatorname{int}\overline A)\setminus I$.

Now $\overline W$ is open. Keep the members $B$ of a countable
local π-base at $x$ contained in $\overline W$. Every neighbourhood
still contains one of them. Each $B\cap W$ is open and nonempty,
lies inside $\overline A$ and contains no isolated point. As in the
boundary argument, $A\cap B\cap W$ is infinite. These countably many
pieces witness the Pytkeev property. $\blacksquare$
