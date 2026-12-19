---
name: Joining an arc to an injective path in a coherent space
kind: general
concerns:
  properties: [coherent, t1, arc-connected, injectively-path-connected]
status: lean
lean: TopologyByExample.ArcJoined.prepend_embedding
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[$T_1$](../properties/t1.md) space. Suppose an
[arc](../properties/arc-connected.md) joins $x$ to $y$, and either
$y=z$ or an [injective path](../properties/injectively-path-connected.md)
joins $y$ to $z$. If $x\ne z$, an injective path joins $x$ to $z$.

## Proof

If $y=z$, use the arc itself. Otherwise let $p$ be the arc from $x$
to $y$ and $q$ the injective path from $y$ to $z$. Their images are
compact and, by $T_1$, saturated. Coherence makes the intersection of
the images compact. Since $p$ is an embedding, the set of parameters
$t$ for which $p(t)$ belongs to the image of $q$ is compact. It contains
$1$, so it has a least element $a$.

Write $p(a)=q(b)$. Follow $p$ up to $a$ and then $q$ from $b$ onwards,
omitting any degenerate segment. No earlier point of $p$ lies on $q$,
so the resulting path is injective. $\blacksquare$
