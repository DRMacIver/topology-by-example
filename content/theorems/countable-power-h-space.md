---
name: A countable power admits an H-space structure iff the space does
kind: transfer
operator: countable-power
rule: iff-all
property: h-space
status: lean
lean: TopologyByExample.countablePower_admitsHSpaceStructure_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb{N}}$
admits an [H-space structure](../properties/h-space.md) if and only if $X$ does.

## Proof

Given an H-space structure on $X$ with unit $e$, multiply sequences
coordinatewise and take the constant sequence at $e$ as unit. Apply each
unit homotopy in all coordinates at once, using the same time parameter.
These maps are continuous in every coordinate, hence continuous into the
product, and the homotopies fix the constant sequence at $e$.

Conversely, suppose $X^{\mathbb{N}}$ has multiplication $\mu$ and unit
$u=(u_0,u_1,\ldots)$. Let $p$ be projection onto the first coordinate and
put $s(x)=(x,u_1,u_2,\ldots)$. Then $ps$ is the identity and $s(u_0)=u$.
The multiplication
$$
xy=p(\mu(s(x),s(y)))
$$
is continuous and satisfies $u_0u_0=u_0$. For either unit homotopy $H$
on the power, the map $(t,x)\mapsto p(H(t,s(x)))$ gives the corresponding
unit homotopy on $X$ and fixes $u_0$ throughout. $\blacksquare$
