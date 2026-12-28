---
name: 'Small second countable $T_1$ spaces are Q-spaces when $\mathfrak p=\mathfrak c$'
kind: implication
hypotheses: [second-countable, t1, cardinality-less-than-c]
conclusion: every-subset-gdelta
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.EverySubsetGDelta.of_small_of_p_eq_c
---
## Statement

Suppose [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Every [second countable](../properties/second-countable.md)
[$T_1$](../properties/t1.md) space of
[size less than $\mathfrak c$](../properties/cardinality-less-than-c.md)
is a [Q-space](../properties/every-subset-gdelta.md).

## Proof

The size bound gives $|X|<\mathfrak p$. Apply the
[Q-set theorem below $\mathfrak p$](q-sets-below-pseudointersection.md)
to $X$ as a subspace of itself. Every subset is then $F_\sigma$, and
taking complements gives the $G_\delta$ property for every subset.
$\blacksquare$
