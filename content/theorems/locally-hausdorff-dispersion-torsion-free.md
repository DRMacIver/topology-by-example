---
name: Torsion-free fundamental groups under local Hausdorffness and countable dispersion
kind: implication
hypotheses: [locally-hausdorff, has-countable-dispersion-set]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.MonotoneLight.torsionFree_of_locallyHausdorff
---
## Statement

Every [locally Hausdorff](../properties/locally-hausdorff.md) space
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Suppose a loop $f:S^1\to X$ has a positive power $n$ representing the
identity. A nullhomotopy of $z\mapsto f(z^n)$ gives a map $F:M\to X$
on the mapping cone of the degree $n$ map of the circle. Concretely, $M$
is the cylinder $I\times S^1$ with its top collapsed and its base
identified by $(0,z)\sim (0,w)$ if $z^n=w^n$. It is compact Hausdorff,
as seen by realising it as the image of the cylinder under
$$
(t,z)\longmapsto (t,(1-t)z^n,t(1-t)z).
$$

Write $F=q\circ p$ by [light factorisation](locally-hausdorff-light-factorisation.md)
through a compact Hausdorff space $Y$, with $q:Y\to X$ having totally
disconnected fibres. The space $X$ is $T_1$, so countable dispersion
gives [dimension at most one](light-map-countable-dispersion-dimension.md)
for $Y$.

Define $g:S^1\to Y$ by $g(z^n)=p([(0,z)])$. Then $q\circ g=f$, and
$p$ on the cylinder contracts $z\mapsto g(z^n)$. Thus
[$g$ is nullhomotopic](nullhomotopic-circle-power.md), and so is $f$.
Basepoint change along the track of the basepoint sends the class of
$f$ to the identity, so that class is trivial. $\blacksquare$
