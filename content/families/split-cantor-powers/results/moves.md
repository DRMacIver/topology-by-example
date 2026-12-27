---
name: 'Homeomorphisms supported in small boxes'
status: lean
lean: TopologyByExample.SplitPower.SplitSet.unrestricted
order: 10
---
## Statement

The homeomorphisms of $X^I$ act transitively. For each point $x$
there are arbitrarily small clopen neighbourhoods $B$ such that
any $y\in B$ is the image of $x$ under a homeomorphism fixing
the exterior of $B$ pointwise.

## Proof

Global transitivity follows by
[exchanging the entries in every factor](exchange.md).
At $x$ use a box prescribed by basic clopen neighbourhoods
$N(x_i,k_i)$ in finitely many factors. For each such factor
choose the two disjoint neighbourhoods used in the exchange
inside $N(x_i,k_i)$ when $y_i\ne x_i$. When they agree use the
identity. In the remaining factors use unrestricted exchanges.
The product map preserves the box. Use it inside the box and
the identity elsewhere. $\blacksquare$
