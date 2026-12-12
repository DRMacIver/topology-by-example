---
name: A product of cardinality two to the continuum
kind: transfer
operator: product
clauses:
- [~arg1.cardinality-at-most-2-to-c, ~arg2.cardinality-2-to-c, result.cardinality-2-to-c]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.powerContinuum_prod
lean_proof: fun h k ↦ TopologyByExample.powerContinuum_prod h k
---
## Statement

If $0 < |X| \leq 2^{\mathfrak c}$ and $|Y| = 2^{\mathfrak c}$, then
$|X \times Y| = 2^{\mathfrak c}$.

## Proof

For any $x \in X$, the slice $\{x\} \times Y$ has cardinality $2^{\mathfrak c}$.
The [upper bound](product-cardinality-at-most-2-to-c.md) follows by multiplying
the bounds on the two factors. $\blacksquare$
