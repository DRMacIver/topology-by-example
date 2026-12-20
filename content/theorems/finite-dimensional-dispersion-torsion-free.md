---
name: Torsion-free fundamental groups under finite dimension, symmetric specialisation and countable dispersion
kind: implication
hypotheses: [finite-dimensional, r0, has-countable-dispersion-set]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.MonotoneLight.torsionFree_of_dimension
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

It suffices to rule out torsion in the
[Kolmogorov quotient](kolmogorov-quotient-torsion-free-fundamental-group.md) $Z$.
This space is $T_1$ by symmetry of specialisation and retains both
[finite dimension](kolmogorov-quotient-covering-dimension.md) and a
[countable dispersion set](kolmogorov-quotient-has-countable-dispersion-set.md).

Suppose $f:S^1\to Z$ represents a loop class whose $n$th power is trivial,
where $n>0$. The nullhomotopy of $z\mapsto f(z^n)$ extends $f$ over
the compact Hausdorff [mapping cone](nullhomotopic-circle-power.md)
of the degree $n$ map. By [light factorisation](finite-dimensional-light-factorisation.md)
this extension factors through a compact Hausdorff space $Y$ with the
map $q:Y\to Z$ having totally disconnected fibres. Consequently $Y$
has [dimension at most one](light-map-countable-dispersion-dimension.md).

Restrict the first map of this factorisation to the base circle to obtain
$g:S^1\to Y$. Then $f=q\circ g$, and $z\mapsto g(z^n)$ contracts by
the extension over the cone. Thus
[$g$ is nullhomotopic](nullhomotopic-circle-power.md), which gives
a free nullhomotopy of $f$. Basepoint change along the path traced by
the basepoint sends the class of $f$ to the identity, so it was trivial.
$\blacksquare$
