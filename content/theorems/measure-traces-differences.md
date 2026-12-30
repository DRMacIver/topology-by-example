---
name: 'The difference set of a set avoiding null tuples'
kind: general
concerns:
  properties: [second-category, baire]
  operators: [product]
status: lean
lean: TopologyByExample.BooleanSierpinski.NullTuples.countable_difference
---
## Statement

Suppose $S\subseteq\mathbb R$ meets every null set countably.
Suppose also that for every null set $N\subseteq\mathbb R^2$
there is a countable $C$ such that all pairs of distinct points
of $S\setminus C$ avoid $N$.

Then $S-S$ also meets every null set countably. In particular,
$S-S$ is meagre in the line.

## Proof

Let $D\subseteq\mathbb R$ be null. The set of pairs $(x,y)$
with $x-y\in D$ is null by Fubini's theorem applied to a Borel
null hull of $D$. Outside the diagonal, pairs from $S$ giving a
difference in $D$ must therefore have a coordinate in some
countable $C$. Fixing that coordinate leaves only countably many
possibilities for the other, since it must lie in a translate of
$D$ or $-D$. The diagonal contributes at most the single value zero.

To see the category consequence, cover the rationals by ordinary
open sets $V_n$ of measures less than $2^{-n}$. Their intersection
is null and its complement meagre. Only countably many points of
$S-S$ lie in that intersection. $\blacksquare$
