---
name: 'Prescribing a visit by the critical orbit'
status: lean
lean: TopologyByExample.mem_closure_quadraticFixedLanding_of_mem_juliaSet
order: 34
---
## Statement

Let $c\in B$ be different from $1/4$ and suppose the orbit of $0$
under $f_c$ never reaches a fixed point. If $W$ is a plane neighbourhood
of a point of the Julia set $J_c$, then arbitrarily near $c$ there
are nonzero parameters $b$ for which the critical orbit visits $W$
and eventually reaches a fixed point.

## Proof

Since $0$ is an interior parameter we can avoid it. Choose a holomorphic
branch $a(b)$ of fixed points near $c$, using $c\ne1/4$.
Some point $y\in\operatorname{int}W$ maps to $a(c)$ in finitely many steps.
Indeed the backward orbit of $a(c)$ contains the distinct points
$a(c)$ and $-a(c)$. A disc meeting $J_c$ cannot miss this backward orbit,
by the omitted-values argument for [backward orbits](../../../families/quadratic-julia-sets/results/backward-orbits.md).

Choose a preimage $t$ of $y$. Every point from $t$ onwards avoids $0$
since otherwise $0$ would eventually reach $a(c)$. Thus we can continue
$t$ holomorphically to $t(b)$ by choosing a finite succession of local
square roots along the inverse orbit. Shrink the parameter disc so that
$\pm t(b)$ are distinct and both map into $W$ and onwards to $a(b)$.

If no critical orbit in this disc reached either target, the functions
$b\mapsto f_b^n(0)$ would omit the two moving targets. Normalising them
to $0$ and $1$ by a holomorphic affine change, the functions are uniformly
bounded at $c$. Schottky's theorem gives bounded orbits throughout a
smaller disc, contrary to $c\in B$. $\blacksquare$
