---
name: 'Dyadic compacta without $\beta\mathbb N$ have $\alpha_1$ under $\aleph_1<\mathfrak b\le\mathfrak c\le\aleph_2$'
kind: implication
hypotheses: [dyadic, ~contains-beta-nat]
conclusion: alpha-1
axioms: [~continuum-above-aleph-two, ~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.CompactHausdorff.dyadic_one_of_no_beta
lean_proof: "@TopologyByExample.CompactHausdorff.dyadic_one_of_no_beta X t h1 h2 (TopologyByExample.Alpha.bounding_of_low_continuum a1 a2)"
---
## Statement

Assume [$\mathfrak c\le\aleph_2$](../axioms/continuum-above-aleph-two.md)
and [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every [dyadic](../properties/dyadic.md) space containing no
[copy of $\beta\mathbb N$](../properties/contains-beta-nat.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

The [bounds for $\mathfrak b$](bounding-number-bounds.md) give
$\aleph_2\le\mathfrak b\le\mathfrak c\le\aleph_2$. Thus
$\mathfrak b=\mathfrak c$, which suffices for the
[cube argument](tower-number-continuum-dyadic-no-beta-implies-alpha-1.md)
to apply. $\blacksquare$
