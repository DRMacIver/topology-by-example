---
name: 'External rays at a periodic point'
status: lean
lean: TopologyByExample.periodic_rays_of_locallyConnectedSpace
order: 20
when: [locally-connected]
---
## Statement

Suppose $J_c$ is locally connected and $z\in J_c$ satisfies $f_c^p(z)=z$
for $p\ge1$. At least one external ray lands at $z$, only finitely many do,
and every such direction $u$ satisfies $u^{2^{pn}}=u$ for some $n\ge1$.

## Proof

Here $c\in M$, since an [escaping parameter](cantor.md) gives a Cantor set,
and $K_c$ is [locally connected](../../filled-quadratic-julia-sets/results/local-connectedness.md).
The inverse Böttcher coordinate $\Phi$ takes the exterior of the unit disc
onto $\mathbb C\setminus K_c$ and satisfies $\Phi(w^2)=f_c(\Phi(w))$.
As for the [parameter rays](../../../spaces/mandelbrot-boundary/results/rays.md),
it extends continuously to the unit circle and maps it onto $J_c$. Thus the
set of directions $u$ for which the ray $r\mapsto\Phi(ru)$ lands at $z$
as $r\downarrow1$ is compact and nonempty.

The power map $u\mapsto u^{2^p}$ preserves this set. The derivative of
$f_c^p$ at $z$ is nonzero since a cycle through $0$ would be superattracting
and lie in the interior of $K_c$. If two rays have the same image direction,
their points at a common radius close to one coincide by local injectivity of
$f_c^p$ near $z$. Hence the two directions are equal.

The power map expands sufficiently short chordal distances on the circle,
as its derivative has constant modulus $2^p>1$ there. The
[expanding injection theorem](../../../theorems/expanding-injection-finite.md)
makes this set of directions finite. The map permutes it. $\blacksquare$
