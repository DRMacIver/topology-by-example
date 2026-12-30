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

Suppose $S\subseteq\mathbb R$ has finite outer measure. Assume that
for every $m\ge 1$ and every Lebesgue null $N\subseteq\mathbb R^m$
there is a countable $C\subseteq\mathbb R$ such that every tuple of
distinct points of $S\setminus C$ avoids $N$.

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
