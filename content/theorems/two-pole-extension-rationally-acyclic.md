---
name: A two-pole extension is rationally acyclic iff the space is
kind: transfer
operator: two-pole-extension
rule: iff-all
property: rationally-acyclic
status: lean
lean: TopologyByExample.TwoPoleExtension.rationallyAcyclicSpace_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ is
[rationally acyclic](../properties/rationally-acyclic.md) if and only if $X$ is
rationally acyclic.

## Proof

The complements of the two poles are
[contractible open extensions](open-extension-contractible.md) intersecting in
[a copy of $X$](two-pole-extension-open-embedding.md), so Mayer–Vietoris over
$\mathbb{Q}$ identifies $H_1(S(X); \mathbb{Q})$ with the kernel of the augmentation map
$H_0(X; \mathbb{Q}) \to \mathbb{Q}$, and
[shifts higher homology](two-pole-extension-homology.md) as
$H_{n+1}(S(X); \mathbb{Q}) \cong H_n(X; \mathbb{Q})$ for all $n \ge 1$.

*If $X$ is rationally acyclic.* Then $X$ is nonempty and path connected, so $S(X)$ is
[path connected](two-pole-extension-path-connected.md), the augmentation on
$H_0(X; \mathbb{Q})$ is an isomorphism giving $H_1(S(X); \mathbb{Q}) = 0$, and
$H_{n+1}(S(X); \mathbb{Q}) \cong H_n(X; \mathbb{Q}) = 0$ for all $n \ge 1$.

*If $S(X)$ is rationally acyclic.* Since $S(X)$ is path connected, $X$ is nonempty (the
two-pole extension of the empty space is discrete of size two). Injectivity of the
augmentation on $H_0(X; \mathbb{Q})$ implies that $X$ has a single path component, and
$H_n(X; \mathbb{Q}) \cong H_{n+1}(S(X); \mathbb{Q}) = 0$ for every $n \ge 1$.
$\blacksquare$
