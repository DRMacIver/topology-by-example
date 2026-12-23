---
name: Cardinality of sharp tilted sheet bouquets
kind: transfer
operator: sharp-tilted-sheet-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.SheetBouquet.sharp_size
lean_proof: "TopologyByExample.SheetBouquet.sharp_size X"
---
## Statement

Let $X$ be a nonempty space. The [sharp tilted sheet bouquet](../operators/sharp-tilted-sheet-bouquet.md) over $X$ has [$\mathfrak c$ points](../properties/cardinality-c.md) if $X$ has [at most $\mathfrak c$ points](../properties/cardinality-at-most-c.md), and only then can it have at most $\mathfrak c$ points. It has [at most $2^{\mathfrak c}$ points](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ has.

## Proof

The [union of the tilted sheets](../spaces/rationally-tilted-sheets/index.md) is a subset of $\mathbb R^3$ that contains a copy of the [Knaster–Kuratowski fan](../spaces/knaster-kuratowski-fan/index.md), so it has $\mathfrak c$ points. The bouquet contains $X$ and a copy of this space, and it is the union of $|X|$ such copies. So it has $\max\{|X|,\mathfrak c\}$ points. $\blacksquare$
