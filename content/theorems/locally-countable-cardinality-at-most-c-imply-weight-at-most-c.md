---
name: A weight bound for locally countable spaces
kind: implication
hypotheses: [locally-countable, cardinality-at-most-c]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.SpreadClosure.weight_of_locallyCountable
---
## Statement

A [locally countable](../properties/locally-countable.md) space
of [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md)
has [weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

Choose a countable neighbourhood $N_x$ at each point $x$. Take
all open sets contained in at least one $N_x$. These form a
base since any open set containing $x$ can be intersected with
the interior of $N_x$. Each $N_x$ has at most $2^{\aleph_0}$
subsets and there are at most $\mathfrak c$ points. $\blacksquare$
