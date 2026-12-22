---
name: A two-pole extension is acyclic iff the space is
kind: transfer
operator: two-pole-extension
rule: iff-all
property: acyclic
status: lean
lean: TopologyByExample.TwoPoleExtension.acyclicSpace_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ is
[acyclic](../properties/acyclic.md) if and only if $X$ is acyclic.

## Proof

*If $X$ is acyclic.* Then $X$ is nonempty and path connected, so $S(X)$ is
[path connected](two-pole-extension-path-connected.md) and has
[trivial first homology](two-pole-extension-trivial-first-homology.md). For every
$n \ge 1$, the [homology shift](two-pole-extension-homology.md) gives
$H_{n+1}(S(X); \mathbb{Z}) \cong H_n(X; \mathbb{Z}) = 0$, so $S(X)$ is acyclic.

*If $S(X)$ is acyclic.* Since $S(X)$ is path connected, $X$ is nonempty (otherwise $S(X)$
is the two-point discrete space, which is disconnected). Because
$H_1(S(X); \mathbb{Z}) = 0$, $X$ is
[path connected](two-pole-extension-trivial-first-homology.md), and for every $n \ge 1$
the [homology shift](two-pole-extension-homology.md) gives
$H_n(X; \mathbb{Z}) \cong H_{n+1}(S(X); \mathbb{Z}) = 0$. Hence $X$ is acyclic.
$\blacksquare$
