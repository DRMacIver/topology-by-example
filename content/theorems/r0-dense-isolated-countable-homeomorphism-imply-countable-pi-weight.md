---
name: R₀ spaces with dense isolated points and a countable homeomorphism group have countable π-weight
kind: implication
hypotheses: [r0, countable-homeomorphism-group, dense-isolated-points]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.SpreadClosure.piWeight_of_countable_homeo
---
## Statement

An [$R_0$](../properties/r0.md) space with
[dense isolated points](../properties/dense-isolated-points.md) and a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md)
has [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

Each isolated singleton is closed. Indeed, if $y$ belongs to the
closure of $\{x\}$ then $x$ belongs to the closure of $\{y\}$, so
openness of $\{x\}$ forces $x=y$. Thus the singletons of isolated points are open and closed, and any two
isolated points may be interchanged by a homeomorphism fixing every
other point. If there are isolated points, they all lie in the orbit
of one of them, which is countable. As every nonempty open set contains
an isolated point, the open singletons form a countable $\pi$-base. $\blacksquare$
