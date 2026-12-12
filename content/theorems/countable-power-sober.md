---
name: A countable power is sober iff its base is
kind: transfer
operator: countable-power
rule: iff-all
property: sober
status: lean
lean: TopologyByExample.soberSpace_countablePower_iff
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
is [sober](../properties/sober.md) if and only if $X$ is.

## Proof

Suppose $X$ is sober. Let $F$ be an irreducible closed subset of the
power. For each $n$, the closure of $\pi_n(F)$ is irreducible and has
a generic point $x_n$. Put $x=(x_n)_n$. Each coordinate condition in a
basic neighbourhood of $x$ defines an open set meeting $F$. There are
only finitely many such conditions, so by irreducibility their
intersection meets $F$. Thus $x\in F$. Conversely, every $y\in F$
satisfies $y_n\in\overline{\{x_n\}}$ for all $n$, so
$y\in\overline{\{x\}}$. Hence $x$ is generic for $F$ and is unique
since the [power is T₀](countable-power-t0.md).

Conversely, suppose the power is sober. Then $X$ is T₀. For an
irreducible closed set $A$ in $X$, let $s(A)$ be its image under the
constant-sequence embedding. The closure of $s(A)$ is irreducible,
so it has a generic point $u$. Projecting onto the first coordinate
and taking closures gives $\overline{\{u_0\}}=A$, since a continuous
map sends the closure of a set into the closure of its image.
Thus $A$ has a unique generic point. $\blacksquare$
