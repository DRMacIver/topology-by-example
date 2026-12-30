---
name: Bounding the cardinality of a Lindelöf Σ-space from its compact subsets
kind: general
concerns: {properties: [lindelof-sigma, t1, compact]}
status: lean
lean: TopologyByExample.LindelofSigma.cardinality_of_compact_bound
---
## Statement

Let $X$ be a [T₁](../properties/t1.md)
[Lindelöf Σ-space](../properties/lindelof-sigma.md).
If every compact subset of $X$ has cardinality at most $\kappa$,
then $|X|\leq\mathfrak c\cdot\kappa$.

## Proof

Fix a compact cover $\mathcal K$ with a countable network $\mathcal N$
modulo $\mathcal K$. For each $K\in\mathcal K$ we have
$$
K=\bigcap\{N\in\mathcal N:K\subseteq N\}.
$$
Indeed, for any $y\notin K$ the set $X\setminus\{y\}$ is an open
neighbourhood of $K$. Some $N\in\mathcal N$ therefore satisfies
$K\subseteq N\subseteq X\setminus\{y\}$, excluding $y$ from the
intersection.

There are at most $2^{\aleph_0}=\mathfrak c$ subfamilies of $\mathcal N$,
so $\mathcal K$ has at most $\mathfrak c$ members. Each has size at
most $\kappa$, giving the bound on their union. $\blacksquare$
