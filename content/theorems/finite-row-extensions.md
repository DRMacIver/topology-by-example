---
name: 'Extending maps into spaces with finite row complements'
kind: general
concerns:
  properties: [t1, injectively-path-connected, closed-retracts]
status: lean
lean: TopologyByExample.FiniteRows.Rows.extend
---
## Statement

Let $X$ have the [topology of finite row complements](finite-row-complements.md).
Let $A$ be closed in a [$T_1$](../properties/t1.md) space $Y$.
A continuous $f\colon A\to X$ extends continuously over $Y$ whenever
$X$ has at least $|Y|$ occupied rows. The new points can have distinct
row labels outside any prescribed forbidden set of labels, provided
at least $|Y|$ occupied rows remain available.

## Proof

Choose a distinct available row for each point of $Y\setminus A$,
and map that point to any point of its chosen row. For a proper closed
subset $C$ of $X$, the preimage inside $A$ is closed in $Y$ since
$A$ is closed. The remaining preimage is finite because $C$ meets
only finitely many rows. Finite sets are closed in $Y$, so the full
preimage is closed. $\blacksquare$
