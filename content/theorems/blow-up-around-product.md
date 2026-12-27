---
name: Fixed points on products of an order complex blow-up with a rationally acyclic factor
kind: general
concerns: {properties: [fixed-point-property, rationally-acyclic, compact, cw-complex]}
status: lean
lean: TopologyByExample.BlowUp.Around.fixed_prod
---
## Statement

Let $P$ be a finite order with rationally acyclic realisation,
and let $B$ be the [blow-up around $P$](../families/order-complex-blow-ups/index.md)
in a dimension divisible by four and greater than $\#P$.
If $Y$ is a rationally acyclic compact CW complex then
$B\times Y$ has the fixed-point property.

## Proof

The [rational homology calculation](blow-up-around-homology.md) and the
[projective trace formula](blow-up-projective-trace.md) show that every
continuous self-map of $B$ has Lefschetz number $1+t+\cdots+t^n$ with $t$
rational and $n$ half the dimension. Since $n$ is even, this sum is
[strictly positive](blow-up-rational-sphere-fixed.md). Choose $y\in Y$.
Projection $B\times Y\to B$ induces an isomorphism on rational
homology by Künneth, with inverse induced by $x\mapsto (x,y)$.
Thus the Lefschetz number of any continuous self-map of the
product equals that of the self-map of $B$ obtained by composing
with this section and projection. It is positive, and the
Lefschetz fixed-point theorem applies to the compact CW product.
$\blacksquare$
