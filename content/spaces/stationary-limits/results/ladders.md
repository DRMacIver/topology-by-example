---
name: Ladders with prescribed second limit
order: 2
status: lean
lean: TopologyByExample.StationaryLimits.ladder
---
## Statement

For any uncountable subset $A$ of the [space](../index.md) and
any $x,b<\omega_1$, there is a ladder in $A$ at some $\alpha>b$
with $\ell(\alpha)=x$.

## Proof

For each $\xi<\omega_1$ choose $f(\xi)\in A$ above $\xi$.
The nonzero limit ordinals $\alpha$ satisfying $f(\xi)<\alpha$
for all $\xi<\alpha$ form a closed unbounded set. They are closed
under increasing limits. To find one above a given bound, build
an increasing sequence with each next term strictly above all
values of $f$ up to the current term, then take its supremum.

By [stationarity](labels.md), some such $\alpha>b$ has label
$x$. The set $A\cap\alpha$ is cofinal in $\alpha$, so contains
a ladder there. One can enumerate the ordinals below $\alpha$
and at each step go beyond the next listed ordinal and the
preceding ladder point. $\blacksquare$
