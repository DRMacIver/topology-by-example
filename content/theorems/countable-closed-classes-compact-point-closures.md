---
name: Countable closed classes inside compact point closures
kind: general
concerns: {properties: [compact, countable, t0]}
status: lean
lean: TopologyByExample.MinimalCompact.smallClasses
---
## Statement

Two points are *topologically indistinguishable* if they belong to exactly
the same open sets. Suppose in $X$ that every singleton has
[compact](../properties/compact.md) closure and every class of topologically
indistinguishable points is [countable](../properties/countable.md).

Then each $x\in X$ has a point $y\in\overline{\{x\}}$ for which
$\overline{\{y\}}$ is precisely the countable class of points
indistinguishable from $y$.

## Proof

Fix $x$ and put $K=\overline{\{x\}}$. Every chain of nonempty closed
subsets of $K$ has nonempty intersection by compactness. By Zorn's lemma
$K$ therefore contains a minimal nonempty closed subset $F$. Since $K$
is closed in $X$, so is $F$.

For every $y\in F$, its closure is a nonempty closed subset of $F$,
so $\overline{\{y\}}=F$. Points with equal closures belong to the same
open sets, since each lies in the closure of the other. Conversely every
point indistinguishable from $y$ belongs to $\overline{\{y\}}$. Thus
$F$ is a single indistinguishability class, countable by hypothesis.
$\blacksquare$
