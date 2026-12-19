---
name: Constant functions reflect the Reznichenko property to the target
kind: transfer
operator: pointwise-function-space
conditions: [arg1.nonempty]
clauses:
  - [~result.reznichenko, arg2.reznichenko]
status: lean
lean: TopologyByExample.ReznichenkoSpace.target
---
## Statement

For nonempty $X$, if [the pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has the [Reznichenko property](../properties/reznichenko.md),
then so does $Y$.

## Proof

The map taking $y$ to the constant $y$ is continuous in every
coordinate, and evaluation at one point gives a continuous left
inverse. Thus $Y$ embeds in $C_p(X,Y)$ and the result follows from
[heredity](reznichenko-hereditary.md). $\blacksquare$
