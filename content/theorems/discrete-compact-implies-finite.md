---
name: Compact discrete spaces are finite
kind: implication
hypotheses: [discrete, compact]
conclusion: finite
status: lean
lean: finite_of_compact_of_discrete
---
## Statement

Every compact [discrete](../properties/discrete.md) space is finite.

## Proof

Let $X$ be compact and discrete. The singletons $\{x\}$, $x \in X$, are open and
cover $X$, so finitely many of them cover $X$. No singleton can be omitted from
a subcover, since $\{x\}$ is the only member of the cover containing $x$. So $X$
has finitely many points. $\blacksquare$
