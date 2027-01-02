---
name: The partial transversal dichotomy is hereditary
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.PartialTransversalDichotomy.of_embedding
---
## Statement

If $Y$ embeds in a space $X$ satisfying the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md),
then $Y$ satisfies it too.

## Proof

Identify $Y$ with its image in $X$. Take pairwise disjoint countably
infinite rows in $Y$ converging to $y\in Y$. Suppose every thinning
admits an infinite partial transversal converging to $y$ in $Y$.
The rows and the transversals still converge to $y$ in $X$.

The dichotomy in $X$ gives a set $A$ converging to $y$ that meets
infinitely many rows in infinite sets. All these intersections lie
in $A\cap Y$. Each neighbourhood of $y$ in $Y$ contains the trace
of a neighbourhood in $X$, so it misses only finitely many points
of $A\cap Y$. $\blacksquare$
