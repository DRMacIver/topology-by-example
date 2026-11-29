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

The singletons $\{x\}$, $x \in X$, are open and cover $X$. A finite subcover
consists of finitely many singletons, and no singleton can be omitted from it,
since $\{x\}$ is the only member of the cover containing $x$. So $X$ is finite.
$\blacksquare$
