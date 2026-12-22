---
name: Toronto spaces on well-orders above the power of the continuum
kind: general
concerns: {properties: [toronto, artinian, hereditarily-connected, t0, lindelof, below-measurable, cardinality-at-most-2-to-c]}
status: lean
lean: TopologyByExample.LowerOrdinal.above_power
---
## Statement

Consider [Toronto](../properties/toronto.md), [Artinian](../properties/artinian.md),
[hereditarily connected](../properties/hereditarily-connected.md)
[T₀](../properties/t0.md) spaces with cardinality greater than
$2^{\mathfrak c}$.

There are both [Lindelöf](../properties/lindelof.md) and non-Lindelöf
examples with cardinality
[below every measurable cardinal](../properties/below-measurable.md).
For either choice of the Lindelöf property, an example failing this
cardinal bound exists exactly when
[a measurable cardinal exists](../axioms/no-measurable-cardinals.md).

## Proof

The cardinal $2^{\mathfrak c}$ itself lies
[below every measurable cardinal](cardinality-at-most-2-to-c-implies-below-measurable.md).
The [construction at larger cardinalities](toronto-artinian-chain-larger.md)
gives the first two examples.

If a measurable cardinal exists, start instead at that cardinal, which
necessarily exceeds $2^{\mathfrak c}$. The same construction gives both
examples above it. Conversely, the cardinality of any example failing
the bound is at least some measurable cardinal. $\blacksquare$
