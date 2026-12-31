---
name: 'Fixed points in compact fans over totally path disconnected spaces'
kind: general
concerns:
  properties: [weakly-locally-compact, t2, totally-path-disconnected, fixed-point-property]
status: lean
lean: TopologyByExample.OstaszewskiFan.fixedPoint
---
## Statement

Let $X$ be a [totally path disconnected](../properties/totally-path-disconnected.md)
[Hausdorff](../properties/t2.md) space with
[compact neighbourhoods](../properties/weakly-locally-compact.md).
The [compact fan](compact-fan-quotient.md) over $X$ has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

Let $f$ be a continuous self-map. If the apex $a$ is fixed we are done.
Otherwise $f(a)=(x,s)$ with $s>0$. Parametrize the ray over $x$ by
$p(t)=q(x,t)$ for the [quotient map](compact-fan-quotient.md) $q$.
This embeds $[0,1]$ as a closed interval in the fan.

Follow the path $g=f\circ p$. Let $b$ be the first time $g$ reaches $a$,
taking $b=1$ if it never does. Then $b>0$ since the set of visits to $a$
is closed. For $t<b$, the path $g$ on $[0,t]$ stays in the open cylinder.
Its projection to $X$ must be constant, so $g(t)$ is on the ray over $x$.
The ray is closed, so $g(b)$ lies on it too.

Thus $v=p^{-1}\circ g$ is continuous on $[0,b]$. We have $v(0)=s>0$
and $v(b)\le b$, since either $v(b)=0$ or $b=1$. By the intermediate
value theorem $v(t)=t$ for some $t$. Then $p(t)$ is a fixed point.
$\blacksquare$
