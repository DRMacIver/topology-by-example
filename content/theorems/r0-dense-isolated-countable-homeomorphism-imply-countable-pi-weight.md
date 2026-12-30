---
name: Countably many symmetries and dense isolated points give a countable π-base in R₀ spaces
kind: implication
hypotheses: [r0, dense-isolated-points, countable-homeomorphism-group]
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
openness of $\{x\}$ forces $x=y$. Thus any two isolated points may
be interchanged by a homeomorphism fixing every other point. All
isolated points lie in a single countable orbit if there are any.
Their open singletons therefore form a countable $\pi$-base. $\blacksquare$
