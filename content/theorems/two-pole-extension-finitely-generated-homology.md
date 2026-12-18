---
name: A two-pole extension has finitely generated total homology iff the space does
kind: transfer
operator: two-pole-extension
rule: iff-all
property: finitely-generated-homology
status: lean
lean: TopologyByExample.TwoPoleExtension.finitelyGeneratedHomologySpace_iff
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) $S(X)$ has
[finitely generated total homology](../properties/finitely-generated-homology.md) if and
only if $X$ does.

## Proof

The complements of the two poles are
[contractible open extensions](open-extension-contractible.md) whose intersection is
[homeomorphic to $X$](two-pole-extension-open-embedding.md). The
[homology shift](two-pole-extension-homology.md) identifies
$H_{n+1}(S(X); \mathbb{Z}) \cong H_n(X; \mathbb{Z})$ for all $n \ge 1$, so eventual
vanishing and finite generation in degrees above $1$ on $S(X)$ correspond directly to
eventual vanishing and finite generation in positive degrees on $X$. Moreover,
$H_0(S(X); \mathbb{Z})$ is always finitely generated (being $\mathbb{Z}$ when $X$ is
nonempty by [path connectedness](two-pole-extension-path-connected.md), and
$\mathbb{Z}^2$ when $X$ is empty). Finally, Mayer–Vietoris gives a short exact sequence
$$
0 \longrightarrow H_1(S(X); \mathbb{Z}) \longrightarrow H_0(X; \mathbb{Z})
\longrightarrow \operatorname{im} \iota \longrightarrow 0
$$
where $\operatorname{im} \iota$ is a subgroup of $\mathbb{Z}^2$, hence finitely
generated. Because $\mathbb{Z}$ is Noetherian, $H_0(X; \mathbb{Z})$ is finitely generated
if and only if $H_1(S(X); \mathbb{Z})$ is finitely generated. $\blacksquare$
