---
name: Continuous functions and prescribed limits
order: 1
status: lean
lean: TopologyByExample.SignLimitTracks.functions
---
## Statement

Write $\pi(r_x)=x$ and
$\pi(v_{a,b})=\pi(\ell_{a,b})=t_a(b)$. For a
[$T_1$ space](../../../properties/t1.md) $Y$, a map $g$ from the
space of tracks to $Y$ is continuous if and only if $g=f\circ\pi$
for some $f:X\to Y$ preserving the prescribed limits.

## Proof

*From continuity to preservation of limits.* Each endpoint of a link
belongs to the closure of that link. Since singletons in $Y$ are closed,
$g$ takes the same value at all three points. Hence $g=f\circ\pi$ with
$f(x)=g(r_x)$. For each $a$, the map $b\mapsto v_{a,b}$ is continuous
by the definition of the topology. Composing with $g$ shows that
$f\circ t_a$ is continuous at $p$. This says exactly that $f(a(i))$
tends along $D$ to $f(L(a))$.

*From preservation of limits to continuity.* Each $f\circ t_a$ is
continuous at $p$ by the limit condition and at every other point
by isolation. Hence the inverse image of an open set under $f\circ\pi$
has open trace on each track. It contains each link whenever it
contains either endpoint, since all three labels agree. $\blacksquare$
