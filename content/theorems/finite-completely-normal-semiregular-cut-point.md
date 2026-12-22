---
name: 'A cut point in a finite completely normal semiregular space'
kind: implication
hypotheses: [finite, t0, connected, completely-normal, semiregular, ~subsingleton]
conclusion: has-cut-point
status: lean
lean: TopologyByExample.HasCutPoint.finite_tree
---
## Statement

Every [finite](../properties/finite.md) [connected](../properties/connected.md)
[$T_0$](../properties/t0.md) space with at least two points that is both
[completely normal](../properties/completely-normal.md) and
[semiregular](../properties/semiregular.md) has a
[cut point](../properties/has-cut-point.md).

## Proof

Use the specialisation order with open sets upward closed. Complete normality
makes the predecessors of each point linearly ordered. Indeed, incomparable
points are separated sets, so they have disjoint open neighbourhoods and
cannot have a common upper bound.

For any minimal point $p$, the principal upper set $\uparrow p$ is therefore
also downward closed. Connectedness makes it the whole space. If deleting $p$
left a connected space, the same argument would give a least point $q$ of
the complement. Then $\uparrow q$ would be a proper dense open set. Any open
neighbourhood of $q$ contains $\uparrow q$, so its closure is the entire space.
This leaves no regular open neighbourhood of $q$ inside $\uparrow q$,
contrary to semiregularity. $\blacksquare$
