---
name: 'From $\alpha_4$ to $\alpha_1$ on weakly first countable completely normal σ-discrete spaces when every $Q$-set is countable'
kind: implication
hypotheses: [weakly-first-countable, completely-normal, sigma-discrete, alpha-4]
conclusion: alpha-1
axioms: ['~uncountable-q-set']
status: lean
lean: TopologyByExample.RadialMore.Weak.of_no_largeQ
lean_proof: >-
  (@TopologyByExample.RadialMore.Weak.of_no_largeQ X t h1 h2 h3 a1).2 h4
---
## Statement

Assume [every $Q$-set in Cantor space is countable](../axioms/uncountable-q-set.md).
Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[completely normal](../properties/completely-normal.md) and
[σ-discrete](../properties/sigma-discrete.md). If
$X$ is [$\alpha_4$](../properties/alpha-4.md), then $X$ is
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Fix a countable set $C\subseteq X$. Intersect the set of limits of
sequences from $C$ with each of the countably many discrete layers.
Each intersection [has the cardinality of a $Q$-set](completely-normal-sequential-limits-q-set.md),
so it is countable. Thus $C$ has only countably many sequential limits.
The [weak base argument on countable subspaces](weak-base-countable-limits-selection.md)
now gives $\alpha_1$. $\blacksquare$
