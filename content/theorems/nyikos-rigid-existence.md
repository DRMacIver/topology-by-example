---
name: A nontrivial separable first countable countably compact regular Hausdorff space with only constant real functions
kind: general
status: lean
lean: TopologyByExample.Nyikos.exists_rigid_nyikos
concerns:
  properties: [regular-hausdorff, separable, first-countable, countably-compact, strongly-connected]
references:
  - {source: bardyla-nyikos-zdomskyy-2025, locator: "Theorem 3.6"}
---
## Statement

Assume $\aleph_1<\mathfrak b=\mathfrak s=\mathfrak c$, where
$\mathfrak b$ is the [bounding number](../axioms/bounding-number-aleph-one.md)
and $\mathfrak s$ the [splitting number](../axioms/splitting-number-aleph-one.md).
There is a [regular Hausdorff](../properties/regular-hausdorff.md),
[separable](../properties/separable.md),
[first countable](../properties/first-countable.md),
[countably compact](../properties/countably-compact.md) space with at
least two points on which [every continuous real function is constant](../properties/strongly-connected.md).

## Proof

Take the [regular separable first countable space $J$ with two specified distinct points](nyikos-small-pair.md).
Its cardinality is at most $\aleph_1<\mathfrak c$, so its
[weight is below the continuum](nyikos-weight.md).
The [embedding theorem](nyikos-rigid-embedding.md) embeds $J$ in
an $\mathbb R$-rigid Nyikos space. The two points of $J$ have
distinct images, which gives nontriviality. $\blacksquare$

The hypothesis holds, for example, under
[Martin's axiom for $\sigma$-centred posets](../axioms/martins-axiom-sigma-centred.md)
together with the failure of the [continuum hypothesis](../axioms/ch.md).
Indeed Martin's axiom in this form gives
[$\mathfrak p=\mathfrak c$](martins-axiom-sigma-centred-implies-p-eq-c.md),
where $\mathfrak p$ is the pseudo-intersection number. Now
[$\mathfrak p\le\mathfrak b$](pseudo-intersection-number-le-bounding-number.md)
and [$\mathfrak p=\mathfrak t$](pseudo-intersection-number-eq-tower-number.md)
for the tower number $\mathfrak t$, while
[$\mathfrak t\le\mathfrak s$](tower-number-le-splitting-number.md).
The [upper bounds by $\mathfrak c$](bounding-dominating-splitting-numbers.md)
give both equalities, and the failure of the continuum hypothesis
gives the strict inequality.
