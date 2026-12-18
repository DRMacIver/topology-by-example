---
name: A product of two nonempty spaces is Markov Rothberger iff both factors are
kind: transfer
operator: product
rule: iff-all
property: markov-rothberger
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CoverGames.markov_rothberger_prod_iff
---
## Statement

For nonempty $X$ and $Y$ the [product](../operators/product.md) $X \times Y$
is [Markov Rothberger](../properties/markov-rothberger.md) if and only if
both $X$ and $Y$ are Markov Rothberger.

## Proof

Use the [point-target theorem](markov-rothberger-point-targets.md).
A countable set of targets suffices for a winning Markov strategy,
since each target can be scheduled for a turn at which the response
contains it.

Every neighbourhood of $(a,b)$ contains $(x,y)$ exactly when every
neighbourhood of $a$ contains $x$ and every neighbourhood of $b$
contains $y$, by the basis of open rectangles. Thus the product of
two countable sets of targets works for the product. Conversely,
project a countable set of targets onto each factor. Every point in
each factor occurs as a coordinate since both factors are nonempty.
$\blacksquare$
