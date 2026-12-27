---
name: 'Bounding the weight'
order: 7
status: lean
lean: TopologyByExample.CountableDeletion.weight
---
## Statement

If $X$ has [weight](../../../properties/weight-at-most-c.md) and
cardinality at most $\mathfrak c$, then $X'$ has weight at most
$\mathfrak c$.

## Proof

Take a base $\mathcal B$ of size at most $\mathfrak c$ for $X$.
A base for $X'$ consists of the sets $B\setminus C$, for $B\in\mathcal B$
and $C$ countable. Indeed, to refine a basic neighbourhood $V\setminus C$
of $x$, choose $B\in\mathcal B$ with $x\in B\subseteq V$ and retain the
same deletion. Each $C$ can be listed in a sequence in $X$ with a blank
symbol allowed, so there are at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ choices for $C$. This gives at most
$\mathfrak c$ pairs $(B,C)$. $\blacksquare$
