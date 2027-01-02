---
value: true
status: lean
lean: TopologyByExample.IntervalLongRay.homeomorphismFixedPointProperty
---
A homeomorphism $F$ of $X$ is [induced by an order automorphism $e$ of $M$](results/automorphisms.md).

*For every $c\in M$ there is $x\ge c$ with $e(x)=x$.* The set $\{e^n(c):n\in\mathbb Z\}$ is countable, so it
[has an upper bound](../open-long-ray/results/countable-sets-bounded.md) and hence
[a supremum](../long-ray/results/conditionally-complete.md) $x$ in $M$. The
automorphism $e$ maps the set onto itself, so it fixes $x$, and $x\ge c$.

Take a fixed point $x$, a point $c>x$ and a fixed point $y\ge c$. Then $F([x,y])=[x,y]$. $\blacksquare$
