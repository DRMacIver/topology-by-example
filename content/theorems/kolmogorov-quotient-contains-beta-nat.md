---
name: Copies of the Stone–Čech naturals and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: contains-beta-nat
status: lean
lean: TopologyByExample.KolmogorovQuotient.containsBetaNat_iff
---
## Statement

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of a space
$X$ contains [a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md) if and only if $X$ does.

## Proof

Call continuous maps $f:X\to Y$ and $g:Y\to X$ a matched pair if
$g^{-1}(f^{-1}(V))=V$ and $f^{-1}(g^{-1}(U))=U$ for all open $V\subseteq Y$
and $U\subseteq X$. The quotient map and a section of it form such a pair,
in either order. So it is enough to show that the property passes from $X$
to $Y$ along a matched pair. Under these maps, $f(g(y))$ is topologically
indistinguishable from $y$, and $g(f(x))$ from $x$.

The map $f$ induces the topology of $X$, since its inverse images of open sets
give every open set of $X$. So if $e:\beta\mathbb{N}\to X$ is an embedding, then
$f\circ e$ induces the topology of $\beta\mathbb{N}$. A map inducing the topology
of a [T₀](../properties/t0.md) space is injective, so $f\circ e$ is an
embedding. $\blacksquare$
