---
name: The contact set of a Gδ point in dimension one
kind: general
concerns:
  properties: [gdelta-points, dim-at-most-one, t1, totally-disconnected, compact]
status: lean
lean: TopologyByExample.MonotoneLight.totallyDisconnected_contact_singleton
---
## Statement

Let $Y$ be compact Hausdorff, let $X$ be $T_1$ with
[$\dim X\le 1$](../properties/dim-at-most-one.md), and let
$f\colon Y\to X$ be continuous with totally disconnected fibres.
If $\{x\}$ is a $G_\delta$ in $X$, the
[contact set](light-contact-density.md) $P(\{x\})$ is totally disconnected.

## Proof

Suppose $C$ is a connected subset with two distinct points. Replacing
it by its closure in $Y$ keeps it connected and inside the closed
contact set, and makes it compact. Write $\{x\}=\bigcap_n U_n$ with
$U_n$ open. Each $C\cap f^{-1}(U_n)$ is
[dense in $C$](light-contact-density.md) and relatively open.
Their intersection is dense by the
[Baire category theorem](countably-compact-regular-implies-baire.md)
for compact Hausdorff spaces. This intersection is the trace of the closed fibre
over $x$, so $C$ lies in that fibre, a contradiction. $\blacksquare$
