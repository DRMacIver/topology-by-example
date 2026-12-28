---
name: Cardinality of a Lindelöf Σ-space with countable compact subsets
kind: implication
hypotheses: [lindelof-sigma, t1, compact-sets-countable]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.LindelofSigma.cardinality
---
## Statement

A [$T_1$](../properties/t1.md) [Lindelöf Σ-space](../properties/lindelof-sigma.md)
in which [every compact subset is countable](../properties/compact-sets-countable.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Take a compact cover $\mathcal K$ and a countable network $\mathcal N$
modulo $\mathcal K$. Each $K\in\mathcal K$ is the intersection of the
members of $\mathcal N$ containing it. Indeed, for each $x\notin K$ the
open set $X\setminus\{x\}$ contains $K$, so some member of $\mathcal N$
contains $K$ and omits $x$.

Thus there are at most $2^{\aleph_0}$ distinct members of $\mathcal K$.
Each is countable, so their union also has size at most $2^{\aleph_0}$.
$\blacksquare$
