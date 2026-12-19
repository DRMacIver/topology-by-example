---
value: false
status: lean
lean: TopologyByExample.Particles.not_simple
---
Consider a single live particle at a fixed position and let its
label increase from zero to one. This gives a path $a$ by the
[definition of the topology](index.md). Its endpoints can also
be joined by [freezing and passing through the empty configuration](path-connected.md).
A covering distinguishes these two paths.

Whenever $x$ can be matched to $y$ with bound less than $1/2$,
write $\delta(x,y)$ for the sum, over the particles of $x$, of the
new label minus the old one. The matching is unique and only
finitely many summands are nonzero. Put $\delta(x,y)=0$ when
there is no such matching. If $y\in B(x,1/4)$ and $z\in B(y,1/4)$,
then
$$
\delta(x,z)=\delta(x,y)+\delta(y,z).
$$
Indeed, the composite matching has bound less than $1/2$. Label
changes telescope along the matched particles, and any particle
added at the first step is frozen, so contributes nothing at the
second step.

Write $X$ for the configuration space. On the set $X\times\mathbb R$
declare a set open if, whenever it contains $(x,r)$, it contains
$(y,r+\delta(x,y))$ for all $y$ sufficiently near $x$. This defines
a topology in which projection to $X$ is continuous. Over
$U=B(x,1/4)$ a trivialization onto $U\times\mathbb R_{\rm disc}$
is given by
$$
(y,r)\longmapsto (y,r-\delta(x,y)).
$$
The second coordinate is locally constant by the addition rule.
On each copy of $U$ the inverse adds $\delta(x,y)$ to a constant,
so the same rule makes it continuous. This gives a covering.

Starting at height zero the path $a$ lifts to $(a(t),t)$, since
nearby labels differ by the corresponding time increment. On the
other hand, a step between comparable points lifts at constant
height, since matching by freezing and adding frozen particles
has increment zero. Thus the path through the empty configuration
lifts with final height zero, while the first lift ends at height
one. Paths homotopic relative to their endpoints have lifts with
the same endpoint when lifted from the same point. Hence $X$ is
not simply connected. $\blacksquare$
