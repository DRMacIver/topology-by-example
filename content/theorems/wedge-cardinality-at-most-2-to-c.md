---
name: Closed-point wedges preserve cardinality at most $2^{\mathfrak{c}}$
kind: transfer
operator: wedge
rule: all-implies
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.GapTransfers.cardinalityAtMostTwoToContinuum_wedge
lean_proof: "TopologyByExample.GapTransfers.cardinalityAtMostTwoToContinuum_wedge h1 h2"
---
## Statement

The [closed-point wedge](../operators/wedge.md) of two spaces of [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) has cardinality at most $2^{\mathfrak{c}}$.

## Proof

When both summands have a closed point, the wedge is a quotient of $X \oplus Y$; otherwise it is a singleton. In either case its cardinality is at most $2^{\mathfrak{c}}$. $\blacksquare$
