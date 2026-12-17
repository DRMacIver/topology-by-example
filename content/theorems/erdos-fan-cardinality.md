---
name: Cardinality of an Erdős fan
kind: transfer
operator: erdos-fan
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~arg1.cardinality-2-to-c, result.cardinality-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.ErdosFan.cardinality
lean_proof: "⟨TopologyByExample.ErdosFan.cardinality_c, TopologyByExample.ErdosFan.cardinality_pow, TopologyByExample.ErdosFan.cardinality_bound⟩"
---
## Statement

For nonempty $X$ the [Erdős fan](../operators/erdos-fan.md) satisfies
$$
|F_E(X)|=\max\{\mathfrak c,|X|\}.
$$
Thus at most $\mathfrak c$ labels give a fan of cardinality $\mathfrak c$,
and $2^{\mathfrak c}$ labels give one of cardinality $2^{\mathfrak c}$.
If the fan has cardinality at most $2^{\mathfrak c}$, so does $X$.

## Proof

The space $E$ has [cardinality $\mathfrak c$](../spaces/complete-erdos-dispersion-space/cardinality-c.md).
The fan is an image of $E\times X$, so its cardinality is at most
$\mathfrak c\cdot|X|=\max\{\mathfrak c,|X|\}$.
The map $q$ is injective on each branch $E\times\{x\}$ and on each
slice $\{e\}\times X$ for $e\ne p$. This gives the reverse bound. $\blacksquare$
