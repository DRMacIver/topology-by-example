---
name: The cardinality is the first uncountable cardinal
status: lean
lean: TopologyByExample.DeletedOrdinalSquare.cardinality
---
## Statement

The deleted ordinal square has cardinality $\aleph_1$.

## Proof

The closed ordinal interval $W$ has cardinality $\aleph_1$, so
$|\Omega| \le |W \times W| = \aleph_1$. The map
$\alpha \mapsto (\alpha, \alpha)$ injects $[0, \omega_1)$ into $\Omega$,
giving the reverse inequality. $\blacksquare$
