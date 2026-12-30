---
name: 'The difference set of a set avoiding null tuples'
kind: general
concerns:
  properties: [second-category, baire]
  operators: [product]
status: lean
lean: TopologyByExample.BooleanSierpinski.NullTuples.difference_set
---
## Statement

Suppose $S\subseteq\mathbb R$ satisfies the
[null tuple avoidance condition](measure-traces-hurewicz-powers.md).
Then $S-S=\{x-y:x,y\in S\}$ meets every null set in a countable set. In particular,
$S-S$ is meagre in the line.

## Proof

The condition for tuples of length one says that $S$ meets every null
set in a countable set. Let $D\subseteq\mathbb R$ be null. The set of pairs $(x,y)$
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

The argument uses the condition only for tuples of length one and two.
