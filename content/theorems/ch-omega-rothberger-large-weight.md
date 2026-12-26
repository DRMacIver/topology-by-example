---
name: An ω-Rothberger space with a Gδ diagonal and weight above the continuum
kind: general
concerns:
  properties: [omega-rothberger, gdelta-diagonal, weight-at-most-c]
axioms: [ch]
status: lean
lean: TopologyByExample.LevelFan.exists_large_of_ch
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). There exists an
[ω-Rothberger](../properties/omega-rothberger.md) space with a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md) and
[weight greater than $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

Take an [ω-Rothberger subspace of the Michael line](ch-michael-omega-rothberger.md)
$X$ with a $G_\delta$ diagonal and an uncountable discrete subspace $D$.
By the continuum hypothesis, $|D|=\mathfrak c$.

Form the fan $F(X,D)$ by adding a point to countably many copies of $X$,
requiring each column over $D$ to converge to that point. The fan is
[ω-Rothberger](level-fan-omega-rothberger.md) and has a
[$G_\delta$ diagonal](level-fan-diagonal.md). Every base of the fan has
[cardinality greater than $|D|$](level-fan-weight.md). $\blacksquare$

The [tail fan](../spaces/tail-fan/index.md) is another example. It is a fan
of the same form over a space of leaves and nodes.
