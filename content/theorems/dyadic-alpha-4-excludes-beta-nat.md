---
name: 'Dyadic $\alpha_4$ spaces exclude $\beta\mathbb N$'
kind: implication
hypotheses: [dyadic, alpha-4]
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.CompactHausdorff.dyadic_no_beta_of_four
lean_proof: "@TopologyByExample.CompactHausdorff.dyadic_no_beta_of_four X t h1 h2"
---
## Statement

No [dyadic](../properties/dyadic.md) space satisfying
[$\alpha_4$](../properties/alpha-4.md)
[contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

The [weight criterion](dyadic-alpha-weight-criterion.md) gives
weight below $\mathfrak b\le\mathfrak c$ by the
[bounds for $\mathfrak b$](bounding-number-bounds.md).
A compact Hausdorff space of weight less than $\mathfrak c$ embeds in
$[0,1]^I$ for some infinite set $I$ with $|I|<\mathfrak c$. This power
[contains no copy of $\beta\mathbb N$](power-copy-beta-nat.md), so
neither does the original space. $\blacksquare$
