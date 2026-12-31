---
name: 'Strict Fréchet selection from countable fan tightness on weakly first countable completely normal σ-discrete spaces when every $Q$-set is countable'
kind: implication
hypotheses: [weakly-first-countable, completely-normal, sigma-discrete, countable-fan-tightness]
conclusion: strictly-frechet-urysohn
axioms: ['~uncountable-q-set']
status: lean
lean: TopologyByExample.RadialMore.Weak.of_no_largeQ
lean_proof: >-
  (@TopologyByExample.RadialMore.Weak.of_no_largeQ X t h1 h2 h3 a1).1 h4
---
## Statement

Assume [every $Q$-set in Cantor space is countable](../axioms/uncountable-q-set.md).
Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md),
[completely normal](../properties/completely-normal.md) and
[σ-discrete](../properties/sigma-discrete.md). If
$X$ has [countable fan tightness](../properties/countable-fan-tightness.md),
then $X$ is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Fix a countable set $C\subseteq X$. Intersect the set of limits of
sequences from $C$ with each of the countably many discrete layers.
Each intersection [has the cardinality of a $Q$-set](completely-normal-sequential-limits-q-set.md),
so it is countable. Thus $C$ has only countably many sequential limits.
The [weak base argument on countable traces](weak-base-countable-limits-selection.md)
now gives strict Fréchet–Urysohn selection. $\blacksquare$
