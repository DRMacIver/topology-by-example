---
name: 'The circle case in the attracting locus'
status: lean
lean: TopologyByExample.isJordanCurve_juliaSet_iff_mainCardioid
order: 12
when: [attracting]
---
## Statement

Suppose $f_c$ has an attracting cycle. Then $J_c$ is a Jordan curve
if and only if $c=\lambda/2-\lambda^2/4$ for some $|\lambda|<1$.

## Proof

By [local connectedness](attracting-landing.md) and the
[circle test](circle.md), we need just decide when the interior of $K_c$
is connected. It contains the attracting cycle. If the interior is connected,
the iterates along multiples of the period form a bounded normal family there.
Any subsequential limit with exponents tending to infinity is constant
on a neighbourhood of each point of the cycle, with that point as value.
The identity theorem forces all these points to coincide. Thus we have
an attracting fixed point $p$. Its multiplier $\lambda=2p$ gives
$c=p-p^2$ as claimed.

Conversely, the given formula gives an attracting fixed point $p=\lambda/2$.
The [interior component](../../filled-quadratic-julia-sets/results/components.md)
$V$ containing $p$ is simply connected and maps into itself. It contains
$c$, since otherwise the inverse branch fixing $p$ would map $V$ into $V$
with derivative of modulus greater than one at $p$, violating Schwarz's lemma.
Here $p=0$ already gives $c=0\in V$. Thus $f_c^{-1}(V)$ is connected by the
[critical value argument](../../filled-quadratic-julia-sets/results/connectedness.md)
and equals $V$. Every boundary neighbourhood meets $V$ by the same
Montel argument as in the [circle test](circle.md). No boundary point
can therefore disconnect $K_c$. Indeed the closure of $V$ contains all
of $J_c$, and any other interior point can be joined to that boundary
along a ray avoiding the deleted point. Apply the
[cut point argument](../../filled-quadratic-julia-sets/results/cuts.md). $\blacksquare$
