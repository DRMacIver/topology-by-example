---
name: Preserving a distinguished closed point in a product
kind: general
concerns: {properties: [has-closed-point], operators: [product]}
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.Distinguished.prod
---
## Statement

Let $X$ have a [distinguished closed point](artinian-distinguished-quotient.md)
$d$. Thus there is another closed point, and any two distinct
closed points with a common generisation include $d$.
If $b$ is the unique closed point of $Y$, then $(d,b)$ is a
distinguished closed point of $X\times Y$.

## Proof

The closed points of the product are exactly $(x,b)$ with $x$ closed
in $X$. Indeed, products of closed singletons are closed, and taking
inverse images along the two coordinate sections gives the converse.
The projection onto $X$ is injective on these points and preserves
common generisations. $\blacksquare$
