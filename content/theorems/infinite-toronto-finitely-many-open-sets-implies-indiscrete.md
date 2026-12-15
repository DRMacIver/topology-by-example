---
name: Infinite Toronto spaces with finitely many open sets are indiscrete
kind: implication
hypotheses: [toronto, ~finite, finitely-many-open-sets]
conclusion: indiscrete
status: lean
lean: TopologyByExample.TorontoSpace.indiscrete_of_finiteOpens
lean_proof: "by have : Infinite X := not_finite_iff_infinite.mp h2; exact TopologyByExample.TorontoSpace.indiscrete_of_finiteOpens h3"
---
## Statement

An [infinite](../properties/finite.md) [Toronto](../properties/toronto.md) space
with [finitely many open sets](../properties/finitely-many-open-sets.md) is
[indiscrete](../properties/indiscrete.md).

## Proof

Let $U$ be open in $X$. At least one of $U$ and $X\setminus U$ has the cardinality
of $X$. Call that subspace $S$. Since $S$ is homeomorphic to $X$, it has the same
finite number of open sets. Restricting open sets to $S$ is surjective and hence
injective. If $S=U$, then $U$ and $X$ have the same restriction, so $U=X$.
If $S=X\setminus U$, then $U$ and $\varnothing$ have the same restriction, so
$U=\varnothing$. $\blacksquare$
