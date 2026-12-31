---
name: 'Strategically Menger spaces with a $G_\delta$-diagonal have weight at most $\mathfrak c$'
kind: implication
hypotheses: [strategically-menger, gdelta-diagonal]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.GDeltaSpace.weight_of_strategic
lean_proof: "@TopologyByExample.GDeltaSpace.weight_of_strategic X t h1 h2"
---
## Statement

Every [strategically Menger](../properties/strategically-menger.md)
space with a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md)
has [weight at most the continuum](../properties/weight-at-most-c.md).

## Proof

The family of all open sets is a basis and has
[cardinality at most $\mathfrak c$](strategic-diagonal-open-sets.md).
$\blacksquare$
