---
name: 'Points fixed throughout every homotopy of the identity'
kind: general
concerns:
  properties: [locally-second-countable, contractible, h-space]
status: lean
lean: TopologyByExample.LuzinResolution.Condensation.fixed
---
## Statement

Assume the [Luzin condition](luzin-resolution-sites.md) on $E$.
Every self-map of the [resolved prism](resolved-prism.md) homotopic
to the identity fixes every
[condensation point](resolved-prism-condensation.md) of its family
of exceptional fibres.

## Proof

Let $f$ be such a map. By [stability of fibres](resolved-prism-stability.md),
there is a countable $C\subseteq E$ with $f[F_y]\subseteq F_y$
for all $y\notin C$. Hence $\pi f=\pi$ on each of those fibres.
At a condensation point every neighbourhood meets one of them, so
the closed equalizer of $\pi f$ and $\pi$ contains the point.

For each fixed $x\in E$, the same argument with $C\cup\{x\}$
gives $z_x f=z_x$ there, since $z_x$ is constant on each $F_y$
with $y\ne x$. Equality of all these coordinates gives the result.
Applying it to every time slice of a homotopy starting at the
identity gives pointwise fixation throughout. $\blacksquare$
