---
name: Hahn–Mazurkiewicz theorem
kind: general
status: lean
lean: TopologyByExample.Peano.hahn_mazurkiewicz
references:
- source: nadler-continuum-theory
  locator: 8.14–8.18, pp. 126–128
---
## Statement

A Hausdorff space is a continuous image of $[0,1]$ if and only if it is
nonempty, compact, metrizable, connected and locally connected.
A space with these five properties is called a *Peano continuum*.

## Proof

*An interval image has the five properties.* Let $g:[0,1]\to X$ be a
continuous surjection. The space $X$ is nonempty, compact and connected.
It is also second countable. To see this, fix a countable basis of the
interval and let $V$ range over finite unions of basis elements. The
sets
$$X\setminus g([0,1]\setminus V)$$
are open because $g$ is a closed map. They form a basis: given $x\in U$
with $U$ open, cover the compact fibre $g^{-1}(x)$ by finitely many
basis elements contained in $g^{-1}(U)$. Their union $V$ gives one of
the displayed open sets containing $x$ and contained in $U$.
A compact Hausdorff space is regular, so second countability makes it
[metrizable](regular-t2-second-countable-implies-metrizable.md).
Finally, a Hausdorff image of a compact locally connected space is
[locally connected](compact-locally-connected-image.md).

*A Peano continuum is an interval image.* The
[Hausdorff–Alexandroff theorem](hausdorff-alexandroff.md) gives a continuous
surjection $f:C\to X$ from the ternary Cantor set. Compact metric spaces
are complete, so local connectedness gives
[local path connectedness](completely-metrizable-locally-connected-implies-locally-path-connected.md).
Connectedness then gives path connectedness: path components are open
and closed in a locally path-connected space. The
[interval-gap extension theorem](closed-interval-subset-path-extension.md)
extends $f$ to a continuous map $g:[0,1]\to X$. Its restriction to $C$
is already onto, so $g$ is onto. $\blacksquare$
