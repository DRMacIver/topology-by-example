---
value: true
status: lean
lean: TopologyByExample.MoreCWSticks.WSP.fpp
---
*The product.* The [acyclicity of $W$](../wedge-two-acyclic-icosahedral-complexes/acyclic.md) and [rational acyclicity of $\Sigma\mathbb{R}P^2$](../suspended-projective-plane/rationally-acyclic.md) imply by the Künneth formula that projection onto $\mathbb{C}P^2$ induces an isomorphism of rational cohomology rings. Thus $H^*(Y;\mathbb{Q})$ has basis $1,u,u^2$ in degrees $0,2,4$. Here $u$ is the pullback of the class dual to a projective line, whose square is dual to a point since two distinct lines meet transversely in one point.

For a continuous $f \colon Y \to Y$, write $f^*u = du$. Then $f^*(u^2) = d^2u^2$, so the Lefschetz number of $f$ is $1+d+d^2 = (d+1/2)^2+3/4 > 0$. The Lefschetz fixed-point theorem for finite CW-complexes gives a fixed point.

*The arc.* The [interval has the fixed-point property](../unit-interval/fixed-point-property.md), so the [closed-point wedge argument](../../theorems/wedge-fixed-point-property.md) applies. If a continuous self-map of $X$ moves $p$, restrict it to the summand containing the image of $p$ and retract onto that summand. A fixed point of the resulting map differs from $p$ and has a singleton fibre under the retraction, so the original map fixes it. $\blacksquare$
