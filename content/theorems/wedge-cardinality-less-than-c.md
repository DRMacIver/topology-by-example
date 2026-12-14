---
name: Closed-point wedges preserve cardinality less than $\mathfrak{c}$
kind: transfer
operator: wedge
rule: all-implies
property: cardinality-less-than-c
status: lean
lean: TopologyByExample.GapTransfers.cardinalityLessThanContinuum_wedge
lean_proof: "TopologyByExample.GapTransfers.cardinalityLessThanContinuum_wedge h1 h2"
---
## Statement

The [closed-point wedge](../operators/wedge.md) of two spaces of [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) has cardinality less than $\mathfrak{c}$.

## Proof

When both summands have a closed point, the wedge is a quotient of $X \oplus Y$; otherwise it is a singleton. $\blacksquare$
