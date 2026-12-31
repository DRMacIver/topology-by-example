---
name: 'Continuous locally injective images preserve countable extent'
kind: general
concerns:
  properties: [countable-extent]
status: lean
lean: TopologyByExample.BoundaryGerms.extent_image
---
## Statement

Let $f:X\to Y$ be a continuous surjection that is injective on
some neighbourhood of each point. If $X$ has
[countable extent](../properties/countable-extent.md), so does $Y$.

## Proof

Let $A\subseteq Y$ be uncountable. Its inverse image is uncountable
and has an accumulation point $x$. Fix a neighbourhood $U$ of $x$
on which $f$ is injective. For any neighbourhood $V$ of $f(x)$,
the neighbourhood $U\cap f^{-1}(V)$ contains some $z\ne x$
with $f(z)\in A$. Then $f(z)\ne f(x)$, so $f(x)$ is an
accumulation point of $A$. $\blacksquare$

A locally injective map has discrete fibres, so this is a special case of
[countable extent under maps with discrete fibres](discrete-fibres-countable-extent-image.md).
