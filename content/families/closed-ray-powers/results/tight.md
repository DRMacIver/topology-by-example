---
name: 'Countable tightness and the index set'
order: 4
status: lean
lean: TopologyByExample.RayPowers.tight_iff
---
## Statement

The power $X$ has [countable tightness](../../../properties/countable-tightness.md)
if and only if $I$ is countable.

## Proof

*Countably many coordinates.* There are only countably many
[basic neighbourhoods](cylinders.md) of the indicated form at each
point. For a point in the closure of a set, take one point of the
set from each such neighbourhood.

*Countable tightness forces countability.* Fix $a<b$ and take the
set of all $x$ such that $S(x)=\{i\mid x_i\ge b\}$ is finite.
Its closure contains the constant point $b$, since we may put $b$
on any finite set of indices and $a$ elsewhere. If a countable
subset $D$ already has that point in its closure, then every $i$
belongs to some $S(x)$ for $x\in D$, by considering the neighbourhood
specifying $x_i\ge b$. Thus $I$ is countable. $\blacksquare$
