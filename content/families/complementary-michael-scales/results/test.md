---
name: 'A Lindelöf product test'
order: 17
status: lean
lean: TopologyByExample.MichaelScale.chooses_of_products
axioms: [dominating-number-aleph-one]
---
## Statement

Assume $\mathfrak d=\aleph_1$ and let $U$ be a free ultrafilter.
Suppose $X$ is Lindelöf and $X\times M(A)$ is Lindelöf for each
family $A$ satisfying the hypothesis of the [product theorem](finite.md).
Then $X$ is $U$-Menger.

## Proof

Otherwise the [upper bound test](sublevels.md) gives a map whose
values are unbounded modulo $U$. As in the [Hurewicz test](all.md)
we may make the values strictly increasing. Apply the
[thinning lemma](thinning.md) to the image. The selected enumerations
form an uncountable family $A$. Each is pointwise bounded by a value
of the map, namely itself. The [closed relation for a Michael product](../../michael-scale-powers/results/obstruction.md)
would make this family countable if $X\times M(A)$ were Lindelöf. $\blacksquare$
