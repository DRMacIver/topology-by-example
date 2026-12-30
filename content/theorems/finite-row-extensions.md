---
name: Maps into finite row complements extend from closed subsets when enough rows are available
kind: general
concerns:
  properties: [t1]
status: lean
lean: TopologyByExample.FiniteRows.Rows.extend
---
## Statement

Let $X$ have the [topology of finite row complements](finite-row-complements.md).
Let $A$ be closed in a [$T_1$](../properties/t1.md) space $Y$.
Let $B$ be a set of labels such that at least $|Y|$ occupied rows have
labels outside $B$. Then every continuous $f\colon A\to X$ extends to
a continuous map $Y\to X$ which sends the points of $Y\setminus A$ to
distinct rows with labels outside $B$.

## Proof

Choose a distinct available row for each point of $Y\setminus A$,
and map that point to any point of its chosen row. For a proper closed
subset $C$ of $X$, the preimage inside $A$ is closed in $Y$ since
$A$ is closed. The remaining preimage is finite because $C$ meets
only finitely many rows. Finite sets are closed in $Y$, so the full
preimage is closed. $\blacksquare$

With $B=\varnothing$, every continuous map $A\to X$ extends over $Y$
as soon as $X$ has at least $|Y|$ occupied rows.
