---
name: 'Countable neighbourhood bases on countable traces at infinity'
kind: general
concerns:
  properties: [locally-relatively-compact, lindelof]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.OnePointTests.trace_of_lindelof_closure
---
## Statement

Let $X$ be [locally relatively compact](../properties/locally-relatively-compact.md)
and suppose the closure of every countable subset of $X$ is
[Lindelöf](../properties/lindelof.md).
In its [one-point compactification](../operators/one-point-compactification.md)
$X^*$, the neighbourhood filter at $\infty$ has a countable base
when restricted to any countable subset.

## Proof

Fix a countable $S\subseteq X^*$ and write $F=\overline{S\cap X}^{\,X}$.
Cover $F$ by countably many open subsets of $X$ with compact closures.
For each of these open sets $U$, the complement of $\overline U^{\,X}$
in $X^*$ is a neighbourhood of $\infty$.

For a closed compact $K\subseteq X$, the compact set $K\cap F$ lies
in the union of finitely many of the chosen open sets. Intersecting
the corresponding neighbourhoods of $\infty$ and taking the trace
on $S$ gives a subset of $S\setminus K$. Thus the traces of the
finite intersections form a countable base. $\blacksquare$
