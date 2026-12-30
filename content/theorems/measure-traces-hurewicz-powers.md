---
name: 'Null tuple avoidance gives hereditarily Hurewicz powers'
kind: general
concerns:
  properties: [hurewicz, omega-hurewicz, hereditarily-lindelof]
  operators: [product]
status: lean
lean: TopologyByExample.BooleanSierpinski.hurewicz_subspace
---
## Statement

A set $S\subseteq\mathbb R$ satisfies the *null tuple avoidance
condition* if for every $m\ge 0$ and every Lebesgue null
$N\subseteq\mathbb R^m$ there is a countable $C\subseteq\mathbb R$
such that every $m$-tuple of distinct points of $S\setminus C$ avoids $N$.
Suppose that $S$ satisfies this condition and has finite outer measure.

Then every subspace of every finite power of the
[measure refinement](measure-traces-closures.md) of $S$ is
[Hurewicz](../properties/hurewicz.md).

## Proof

For each sequence of open families in a finite power, take the
[finite selections up to a null set](measure-traces-finite-selections.md).
The exceptional tuples lie on countably many coordinate slices and
diagonals by hypothesis. The
[selection argument by induction on tuple length](hurewicz-exceptional-tuples.md)
removes all the exceptions. $\blacksquare$

For $m=0$ the condition always holds, since the only null subset of a
one-point space of measure one is empty. For $m=1$ it says that $S$
meets every null set in a countable set. Thus every countable set
satisfies the condition, while an uncountable one satisfying it is a
[Sierpiński set](../axioms/exists-sierpinski-set.md), whose existence
is not provable in ZFC.
