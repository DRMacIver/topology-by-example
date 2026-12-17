---
name: Knaster–Kuratowski quotient fan
arity: 1
lean: TopologyByExample.KnasterQuotient.Space {arg1}
notation: 'Q_K({arg1})'
phrase: the Knaster–Kuratowski quotient fan over {arg1}
---
## Definition

Let $K$ be the [Knaster–Kuratowski fan](../spaces/knaster-kuratowski-fan/index.md)
and $p$ its apex. The **Knaster–Kuratowski quotient fan** over $X$ is
the quotient of $X\times K$ identifying all points of $X\times\{p\}$
to a single tip. For empty $X$ the quotient is empty.

## Description

Write $q$ for the quotient map. It is closed, since the saturation of
a closed set is either that set or its union with $X\times\{p\}$.
Away from the tip the quotient contains an open copy of
$X\times(K\setminus\{p\})$. Indeed every open subset of this product
is open and saturated in $X\times K$. For each $z\ne p$ the map
$x\mapsto q(x,z)$ is a closed embedding, being continuous, injective
and closed.
