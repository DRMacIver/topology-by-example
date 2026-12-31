---
name: Bounding the cardinality of a Lindelöf Σ-space from its compact subsets
kind: general
concerns: {properties: [lindelof-sigma, compact]}
status: lean
lean: TopologyByExample.LindelofSigma.cardinality_of_compact_bound
---
## Statement

Let $X$ be a [Lindelöf Σ-space](../properties/lindelof-sigma.md).
If every compact subset of $X$ has cardinality at most $\kappa$,
then $|X|\leq\mathfrak c\cdot\kappa$.

## Proof

Fix a compact cover $\mathcal K$ with a countable network $\mathcal N$
modulo $\mathcal K$. For each $K\in\mathcal K$ let
$$
A_K=\bigcap\{N\in\mathcal N:K\subseteq N\}.
$$
Then $K\subseteq A_K$, and $A_K$ lies in every open neighbourhood
of $K$, since any such neighbourhood contains a network member
containing $K$. Hence $A_K$ is compact. Indeed, given an open cover
of $A_K$, take a finite subfamily covering $K$. Its union is an
open neighbourhood of $K$ and so covers $A_K$ as well.

There are at most $2^{\aleph_0}=\mathfrak c$ subfamilies of $\mathcal N$,
so there are at most $\mathfrak c$ distinct sets $A_K$. Each has size
at most $\kappa$, and together they cover $X$. $\blacksquare$
