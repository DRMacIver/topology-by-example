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

A [Hausdorff](../properties/t2.md) space is a continuous image of $I$ if and
only if it is nonempty, compact, [metrizable](../properties/metrizable.md),
[connected](../properties/connected.md), and
[locally connected](../properties/locally-connected.md). A space with these
five properties is called a *Peano continuum*.

## Proof

*An interval image has the five properties.* Let $g : I \to X$ be a continuous
surjection. Because $I$ is nonempty, compact, and connected, so is $X$. To see
that $X$ is second countable, fix a countable base of $I$ and let $V$ range
over finite unions of its members. Because $g$ is a continuous map from a
compact space to a Hausdorff space, $g$ is closed, so each set
$$
X \setminus g(I \setminus V)
$$
is open in $X$. These countably many sets form a base for $X$: given an open
set $U \subseteq X$ and $x \in U$, cover the compact fibre $g^{-1}(\{x\})$ by
finitely many basic open sets of $I$ contained in $g^{-1}(U)$, and let $V$ be
their union; then $x \in X \setminus g(I \setminus V) \subseteq U$. A compact
Hausdorff space is regular, so second countability makes $X$
[metrizable](regular-t2-second-countable-implies-metrizable.md). Finally, a
Hausdorff continuous image of a compact locally connected space is
[locally connected](compact-locally-connected-image.md).

*A Peano continuum is an interval image.* The
[Hausdorff–Alexandroff theorem](hausdorff-alexandroff.md) gives a continuous
surjection $f : C \to X$ from the ternary Cantor set $C \subseteq I$. Because
compact metric spaces are complete, local connectedness gives
[local path connectedness](completely-metrizable-locally-connected-implies-locally-path-connected.md).
In a locally path-connected space every path component is open (each of its
points has a path-connected open neighbourhood contained in it) and hence
clopen; connectedness and nonemptiness of $X$ therefore make $X$ path
connected. The
[interval-gap extension theorem](closed-interval-subset-path-extension.md)
extends $f$ to a continuous map $g : I \to X$. Since $g|_C = f$ is already
surjective, $g$ is surjective. $\blacksquare$
