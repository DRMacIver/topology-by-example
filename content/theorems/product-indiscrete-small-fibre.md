---
name: Small indiscrete fibres obstruct local injective path connectedness
kind: transfer
operator: product
clauses:
  - [~arg2.indiscrete, ~arg1.has-isolated-point, ~result.locally-injectively-path-connected, ~arg2.cardinality-less-than-c, arg2.subsingleton]
lean_proof: fun _ _ _ h ↦ TopologyByExample.IndiscreteProd.small_fibre (X := X) h
exchange: true
status: lean
lean: TopologyByExample.IndiscreteProd.small_fibre
---
## Statement

Let $X$ have an [isolated point](../properties/has-isolated-point.md)
and $I$ be [indiscrete](../properties/indiscrete.md) with
$2\leq |I|<\mathfrak c$. Then $X\times I$ is not
[locally injectively path connected](../properties/locally-injectively-path-connected.md).

The same holds with the two factors exchanged.

## Proof

The fibre over an isolated point is open. Every nonempty open subset of
the fibre is the whole fibre, but the fibre is too small to contain an
injective image of the unit interval. Thus no point in it has a basis
of injectively path connected neighbourhoods.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
