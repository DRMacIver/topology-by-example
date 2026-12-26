---
name: Countable real images of small strategically Menger F-spaces
kind: general
concerns:
  properties: [f-space, cardinality-less-than-2-to-c, strategically-menger]
status: lean
lean: TopologyByExample.FSpace.countable_range_of_strategicallyMenger
---
## Statement

Every continuous real-valued function on a
[strategically Menger](../properties/strategically-menger.md)
[F-space](../properties/f-space.md) of
[cardinality less than $2^{\mathfrak c}$](../properties/cardinality-less-than-2-to-c.md)
has countable image.

## Proof

Let $f:X\to\mathbb R$ be continuous. The inverse image of every
finite set is a $G_\delta$, since every closed subset of $\mathbb R$
is a $G_\delta$. If $A\subseteq X$ is covered by the closures of finitely
many members of each nonempty open cover of $X$, then
[$f[A]$ is finite](f-space-finite-images-closure-covers.md).
The [countable image criterion](strategically-menger-countable-images.md)
now applies. $\blacksquare$
