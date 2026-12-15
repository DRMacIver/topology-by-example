---
name: Interval fan
arity: 1
lean: TopologyByExample.IntervalFan {arg1}
notation: F({arg1})
phrase: the interval fan over {arg1}
---
## Definition

Join each $x\in X$ to a common apex $a$ by an interval. The
interval fan $F(X)$ has underlying set
$(X\times[0,1))\sqcup\{a\}$. Write $e_x(t)=(x,t)$ for $t<1$ and
$e_x(1)=a$. A subset $U$ is open exactly when

* $\{x:(x,0)\in U\}$ is open in $X$, and
* $e_x^{-1}(U)$ is open in $[0,1]$ for every $x\in X$.

These tests define a topology since inverse images preserve unions and
intersections. A homeomorphism of the bases relabels the intervals and
preserves both tests, giving a homeomorphism of the fans.

## Notes

The [base](../theorems/interval-fan-base.md) is closed in $F(X)$.
When $X$ is totally path disconnected, the fan has the
[fixed-point property](../theorems/interval-fan-fixed-point-property.md)
and is [weakly contractible](../theorems/interval-fan-weakly-contractible.md).
