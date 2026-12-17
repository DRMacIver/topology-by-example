---
name: F-spaces with vanishing Euler characteristic are basically disconnected
kind: implication
hypotheses: [f-space, euler-characteristic-zero]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.FiniteComponentRange.basicallyDisconnected_of_euler
---
## Statement

F-spaces with vanishing Euler characteristic are basically disconnected.

## Proof

Vanishing Euler characteristic includes finite dimensionality of
$H_0(X;\mathbb{Q})$.
Degree-zero homology is free on the path components, so there
are only finitely many of them.

A continuous real function $f$ on an F-space is constant along each
path. Indeed, suppose its values increase between the endpoints,
and let $a$ lie strictly between them. Write $\gamma$ for the path and $t$
for the last time its value under $f$ is $a$. For every $\delta>0$
with $t+\delta\leq 1$, the intermediate value theorem gives all
values in $(a,f(\gamma(t+\delta))]$ on $(t,t+\delta]$.
The continuous function equal to $(f-a)\sin(1/(f-a))$ where $f>a$
and zero elsewhere therefore has positive and negative sets whose
closures both contain the point at that last time. These sets are
disjoint cozero sets, a contradiction.

Consequently every continuous real function has finite image.
The nonzero part of this finite image is closed in the real line.
Its inverse image is the cozero set, which is therefore closed
as well as open. In particular its closure is open. $\blacksquare$
