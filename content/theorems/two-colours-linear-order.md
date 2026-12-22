---
name: 'Two-colouring a linear order'
kind: general
concerns: {properties: [go-space, countable-dimensional]}
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.two_colours
---
## Statement

Every linear order admits a two-colouring in which each nonempty
monochromatic interval of the form $[x,y)$ has a greatest element.

## Proof

Fix an auxiliary well-order and colour the points in that order.
At each point $c$, consider all previously coloured points lying strictly
to its left in the original order. If they have a greatest element $b$,
give $c$ the opposite colour to $b$. Otherwise use the first colour.

For $x<y$, let $b$ be the first point of $[x,y)$ to receive a colour.
If $(b,y)$ is nonempty, let $c$ be its first point to receive a colour.
At that stage $b$ is the greatest previously coloured point to the left
of $c$, so the two have opposite colours. Thus if $[x,y)$ is monochromatic,
$(b,y)$ is empty and $b$ is its greatest element. $\blacksquare$
