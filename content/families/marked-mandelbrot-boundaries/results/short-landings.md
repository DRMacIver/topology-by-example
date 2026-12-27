---
name: 'Repelling landings are dense in the marked boundary'
status: lean
lean: TopologyByExample.closure_quadraticShortLanding
order: 6
---
## Statement

Fix an entire marking $g$ and let $L_g=\{c:g(c)\in K_c\}$.
Write $D_g$ for the parameters $c$ where the orbit of $g(c)$ eventually
lands on a repelling cycle of period one or two.
Then $\overline{D_g}=\partial L_g$. For $g(c)=z$ this gives the
marked boundary $\partial M_z$.

## Proof

*Countability.* A continuous choice of points in $K_c$ on a whole
[large parameter circle](../../../spaces/quadratic-julia-graph/results/no-section.md)
is impossible. Thus there is a parameter where the marked orbit
escapes. No two different iterates of $g(c)$ are identically equal
as functions of $c$. Their coincidences form a countable union of
discrete zero sets, containing $D_g$.

*Repelling landings are on the boundary.* A finite orbit is bounded.
At an interior parameter a common escape bound on a small disc makes
the holomorphic iterates equicontinuous by Cauchy's estimates.
Suppose a marked orbit lands on a repelling periodic point of period
dividing two after $m$ steps. On nearby parameters the terms at times $m,m+2,m+4,\ldots$
then all stay in a small neighbourhood of that point. The second
iterate expands distances there by a uniform factor greater than one,
by continuity of its divided difference. Thus the terms at times
$m$ and $m+2$ must be equal throughout a disc, contrary to countability.

*Approximating the frontier.* Fix $c\in\partial L_g$. The set $L_g$
is closed, so the marked orbit at $c$ is bounded. Choose two
[holomorphic sections of the Julia sets](../../../spaces/quadratic-julia-graph/results/sections.md)
landing on cycles of period dividing two. Choose their values at
$c$ distinct and outside the marked orbit. This is possible because
[Julia sets are perfect](../../quadratic-julia-sets/results/perfect.md)
and the sections can start in any prescribed open part. If the
marked orbit is infinite it cannot meet either finite orbit, and if
finite we avoid it when choosing those parts.

Both cycles are repelling. Their second-iterate multipliers have
modulus at least one. A smaller modulus would give a small disc mapped
into itself by the second iterate, putting the periodic point in the
interior of $K_c$ although it is on $J_c$. The derivative of the
second iterate at each moving periodic point varies holomorphically
with the parameter. Equality would make it constant by the minimum
modulus principle, contrary to [finiteness for a fixed multiplier](../../filled-quadratic-julia-sets/results/multiplier-fibres.md).

If the iterates missed both moving targets on some disc around $c$,
subtracting the first target and dividing by the difference of the
targets would give a family omitting zero and one, bounded at $c$.
Schottky's theorem would give a common bound on a smaller disc and
put $c$ in the interior. So arbitrarily near $c$ there is a hit.
It occurs at a different parameter by the choice of targets. $\blacksquare$
