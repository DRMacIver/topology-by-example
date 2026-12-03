---
name: Countable metrizable initial stages of Good’s space
kind: general
status: lean
lean: TopologyByExample.GoodDowker.ordinal_initial_segments
references:
- {source: good-1996-dowker-manifolds, locator: "the rigid-limit construction, p. 3; Example 2.1, p. 4"}
---
## Statement

Assume [club guessing with cofinal intersections](../axioms/club-guessing-star.md).
Every proper closed ordinal initial segment $[0, \beta]$ ($\beta < \omega_1$)
of [Good’s ordinal Dowker space](good-ordinal-dowker.md) is countable, clopen,
and [metrizable](../properties/metrizable.md) with the subspace topology.

## Proof

For every $\alpha \le \beta$, the basic neighbourhood $B_\alpha(0)$ lies in
$[0, \beta]$, so $[0, \beta]$ is open. For every $\alpha > \beta$, some basic
neighbourhood $B_\alpha(k)$ lies in $(\beta, \alpha]$, so the complement of
$[0, \beta]$ is also open; thus $[0, \beta]$ is clopen.

Because $\beta < \omega_1$, the initial segment $[0, \beta]$ is countable.
By the [compact clopen base theorem](good-ordinal-compact-bases.md), each point
has a countable neighbourhood base of clopen sets, so $[0, \beta]$ is regular,
Hausdorff, and first-countable. Taking the union of these countable local bases
over the countable set $[0, \beta]$ gives a countable base, so $[0, \beta]$ is
second countable. Since
[regular second-countable Hausdorff spaces are metrizable](regular-t2-second-countable-implies-metrizable.md),
$[0, \beta]$ is metrizable. $\blacksquare$
