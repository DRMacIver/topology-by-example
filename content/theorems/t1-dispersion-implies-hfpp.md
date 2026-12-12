---
name: Every homeomorphism of a T₁ space with a dispersion point has a fixed point
kind: implication
hypotheses: [t1, has-dispersion-point]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.hasDispersionPoint_hfpp
---
## Statement

Every [T₁](../properties/t1.md) space with a
[dispersion point](../properties/has-dispersion-point.md) has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Let $p$ be a dispersion point of $X$. If $X$ is a singleton the conclusion
is immediate. Otherwise $X$ is infinite, since a finite T₁ space is discrete
and $X$ is connected.

Suppose $q$ is a second dispersion point. The space $X\setminus\{p\}$ is
totally disconnected and has at least two points, so it has a nonempty
relatively clopen subset $C$ missing $q$. Then $C$ is open in $X$ and
$C\cup\{p\}$ is closed in $X$. Furthermore $C\cup\{p\}$ is connected.
Otherwise the side of a separation missing $p$ would be open in $C$ and
closed in $C\cup\{p\}$, hence a nonempty proper clopen subset of $X$.

Thus $X\setminus\{q\}$ contains the nontrivial connected set $C\cup\{p\}$,
a contradiction. Every homeomorphism carries a dispersion point to a
dispersion point, so every homeomorphism fixes $p$. $\blacksquare$
