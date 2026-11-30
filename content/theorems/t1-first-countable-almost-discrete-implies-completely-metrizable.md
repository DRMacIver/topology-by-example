---
name: First countable almost discrete T₁ spaces are completely metrizable
kind: implication
hypotheses: [t1, first-countable, almost-discrete]
conclusion: completely-metrizable
status: lean
lean: TopologyByExample.isCompletelyMetrizableSpace_of_almostDiscreteSpace
cross_ids:
  pi-base: [T000643]
---
## Statement

Every [T₁](../properties/t1.md) [first countable](../properties/first-countable.md)
[almost discrete](../properties/almost-discrete.md) space is
[completely metrizable](../properties/completely-metrizable.md).

## Proof

Let $X$ be such a space, with $p$ its only point that is not isolated, and let
$V_0, V_1, V_2, \dots$ be a countable neighbourhood basis at $p$. Each $V_k$
contains $p$. Every point $y \ne p$ lies outside some $V_k$: since $X$ is T₁,
$X \setminus \{y\}$ is a neighbourhood of $p$, so it contains some $V_k$.

Let $D = X \cup \{\ast\}$, with $\ast$ a new point, carry the discrete topology,
and give $D^{\mathbb{N}}$ the product topology. Define $g \colon X \to D^{\mathbb{N}}$
by $g(y)_k = \ast$ if $y \in V_k$ and $g(y)_k = y$ otherwise. So $g(p)$ is the
constant sequence $\ast$. We show that $g$ is a homeomorphism onto a closed subset
of $D^{\mathbb{N}}$.

*$g$ is continuous.* It suffices that each coordinate $y \mapsto g(y)_k$ is
continuous. It is continuous at each $y \ne p$, which is isolated, and at $p$,
since it takes the value $\ast = g(p)_k$ on the neighbourhood $V_k$ of $p$.

*$g$ is injective.* If $y \ne p$, choose $k$ with $y \notin V_k$; then
$g(y)_k = y$, and $g(z)_k = y$ forces $z = y$. So $g(y) = g(z)$ implies $y = z$
whenever one of $y, z$ differs from $p$, and trivially otherwise.

*$g$ maps closed sets to closed sets.* Let $C \subseteq X$ be closed and
$w \notin g(C)$; we find a neighbourhood of $w$ disjoint from $g(C)$. Suppose first
that $w_k = y \in X$ for some $k$. The set $W = \{w' : w'_k = y\}$ is an open
neighbourhood of $w$, and if $g(c) \in W$ then $c = y$. If $y \notin C$, then $W$
is disjoint from $g(C)$. If $y \in C$, then $w \ne g(y)$, and $W \setminus \{g(y)\}$
is a neighbourhood of $w$ (points are closed in the Hausdorff space
$D^{\mathbb{N}}$) disjoint from $g(C)$. Suppose instead that $w_k = \ast$ for
every $k$. Then $w = g(p)$, so $p \notin C$. Since $X \setminus C$ is a
neighbourhood of $p$, it contains some $V_k$. The set $\{w' : w'_k = \ast\}$ is an
open neighbourhood of $w$, and if $g(c)$ lies in it then $c \in V_k$, so
$c \notin C$; so it is disjoint from $g(C)$.

A continuous injective closed map is a homeomorphism onto its image, which is
closed. Now $D$ is [completely metrizable](discrete-implies-completely-metrizable.md),
so $D^{\mathbb{N}}$ is
[completely metrizable](countable-power-completely-metrizable.md), and a closed
subspace of a complete metric space is complete in the restricted metric. So $X$ is
completely metrizable. $\blacksquare$
