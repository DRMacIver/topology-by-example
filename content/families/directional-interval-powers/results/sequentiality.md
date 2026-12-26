---
name: 'The sequentiality criterion'
status: lean
lean: TopologyByExample.DirectionalInterval.sequential_iff
order: 22
---
## Statement

The power $D^I$ is sequential if and only if $I$ is countable.

## Proof

*If $I$ is countable.* Countably many factors with countable
neighbourhood bases give a [first countable product](../values/first-countable.md),
hence a sequential space.

*If the product is sequential.* Call the set of indices where
$x_i\ne R(0)$ the support of $x$. Points of countable support
form a dense set, since a basic open set restricts only finitely
many coordinates. This dense set is sequentially closed. Indeed
outside the union of the supports of a sequence all terms in a
coordinate are $R(0)$, so every limit has the same coordinate
there by the [$T_1$ property](../values/t1.md). The union of
countably many countable supports is countable.

Sequentiality now makes this dense set closed, so it contains the
constant point with value $L(1)$. Its support is $I$. $\blacksquare$
