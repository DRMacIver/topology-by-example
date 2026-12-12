---
value: false
status: lean
lean: TopologyByExample.GillmanJerisonLambda.not_homeomorphismFixedPointProperty
---
## Proof

Identify $\mathbb{R}$ with its image in $\beta\mathbb{R}$. Translation by
one extends to a homeomorphism $T$ of $\beta\mathbb{R}$ by the universal
property of the Stone–Čech compactification. Indeed, the extensions of the
two translations by $1$ and $-1$ are inverse by density of $\mathbb{R}$.

Since $\mathbb{N}=\{0\}\cup T(\mathbb{N})$, taking closures gives
$H=\{0\}\cup T(H)$. Thus $T(H)\setminus\mathbb{R}=H\setminus\mathbb{R}$.
As $T$ preserves the real line, it maps the deleted set
$H\setminus\mathbb{N}=H\setminus\mathbb{R}$ onto itself and restricts to
a homeomorphism of $\Lambda$.

The circle-valued function $x\mapsto e^{\pi i x}$ extends continuously
to a map $F$ on $\beta\mathbb{R}$. The identity $F(T(x))=-F(x)$ holds on
the real line and hence everywhere by density. No point of the unit circle
equals its negative, so $T$ has no fixed point. $\blacksquare$
