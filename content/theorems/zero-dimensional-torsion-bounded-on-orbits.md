---
name: Continuous real functions are bounded on orbits in zero-dimensional spaces with a torsion homeomorphism group
kind: general
concerns: {properties: [zero-dimensional, torsion-homeomorphism-group, pseudocompact]}
status: lean
lean: TopologyByExample.HomeoGroups.bounded_on_orbit
---
## Statement

Let $X$ be [zero-dimensional](../properties/zero-dimensional.md) and
have a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md).
For every continuous $g:X\to\mathbb R$ and every $x\in X$, the
restriction of $g$ to the [homeomorphism orbit](../properties/finitely-many-orbits.md) of $x$ is bounded above.

## Proof

If it is unbounded above, put $t_0=0$. Given $t_n$ choose a
homeomorphism $f_n$ with $g(f_n(x))>t_n$, and set
$t_{n+1}=g(f_n(x))+1$. Choose a clopen neighbourhood $D_n$ of
$f_n(x)$ contained in $g^{-1}((t_n,t_{n+1}))$.

These clopen sets are pairwise disjoint. Since $t_n\ge n$, every
point has a neighbourhood meeting only finitely many of them. The
[clopen family construction](clopen-families-torsion-orbits.md)
now gives a homeomorphism of infinite order. $\blacksquare$

## Remarks

Applying the result to $-g$ shows that $g$ is also bounded below on
each orbit.
