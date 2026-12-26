---
name: Positive homology of an infinite power is zero or infinitely generated
kind: general
concerns:
  properties: [finitely-generated-homology, acyclic, rationally-acyclic]
status: lean
lean: TopologyByExample.ProductDomination.power_positive
---
## Statement

For an infinite set $J$, a space $X$, a commutative ring $R$ and
$n>0$, if $H_n(X^J;R)$ is finitely generated then it vanishes.

## Proof

The empty space has zero homology. Otherwise partition $J$ into
two sets of the same cardinality as $J$. Restricting to the two
blocks and reindexing gives a homeomorphism
$$
X^J\cong X^J\times X^J.
$$
Apply the [product domination theorem](product-domination-homology.md)
to this homeomorphism and its inverse. $\blacksquare$
