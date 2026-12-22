---
name: F-spaces with open path components are basically disconnected
kind: implication
hypotheses: [f-space, open-path-components]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.basicallyDisconnected_of_openPathComponents
---
## Statement

F-spaces with open path components are basically disconnected.

## Proof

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

Since path components are open, every cozero set and its complement
are unions of open sets. The cozero set is thus already clopen,
so its closure is open. $\blacksquare$
