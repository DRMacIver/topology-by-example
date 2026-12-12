---
name: Local compactness and cofinite refinement
kind: transfer
operator: cofinite-refinement
rule: iff-all
property: locally-compact
status: lean
lean: TopologyByExample.CofiniteRefinement.locallyCompactSpace_iff
---
## Statement

The [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is [locally
compact](../properties/locally-compact.md) if and only if $X$ is locally compact.

## Proof

Suppose first that $R(X)$ is locally compact. Given $x\in U$ with $U$ open in $X$,
take a compact neighbourhood $K$ of $x$ in $R(X)$ inside $U$. It contains a basic
neighbourhood $V\setminus F$. Then $K\cup(F\cap U)$ is
[compact](cofinite-refinement-compact.md) in $X$, is contained in $U$ and contains the
open neighbourhood $V\cap U$ of $x$.

Conversely, suppose $X$ is locally compact. Given $x\in U\setminus F$ with $U$ open
and $F$ finite, shrink $U$ to an open neighbourhood $V$ of $x$ such that every point
of $V\cap F$ belongs to every open neighbourhood of $x$ in $X$. To do this, intersect
$U$ with one neighbourhood omitting each point of $F$ that can be omitted.

Take a compact neighbourhood $K$ of $x$ in $X$ inside $V$. The set $K\setminus F$ is
still compact in $X$. Indeed, any open cover of it already covers $K$ because a member
containing $x$ contains $V\cap F$. Thus $K\setminus F$ is compact in $R(X)$, where it
is a neighbourhood of $x$ inside $U\setminus F$. $\blacksquare$
