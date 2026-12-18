---
name: Sequence-split Erdős norm-graph product
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ErdosNormSplit.Space
  module: TopologyByExample.Spaces.ErdosNormSplit
forms:
  subject: the sequence-split Erdős norm-graph product
---
## Definition

Let $Y$ be the [Erdős norm-graph extension](../erdos-norm-extension/index.md), with dyadic coordinate map $g_0 : Y \to C^{\mathbb{N}}$ where $C = \{0\} \cup \{2^{-m} : m \in \mathbb{N}\}$, and let $B = Y \times \mathbb{Q}$. Define the continuous finite-to-one map $f : B \to C^{\mathbb{N}} \times \mathbb{Q}$ by $f(y, q) = (g_0(y), q)$; every fibre of $f$ has size at most $2$, with the two points $g(0)$ and $p = (0, 1)$ in $Y$ sharing the zero sequence in $C^{\mathbb{N}}$.

Fix a countable clopen basis $\mathcal{B}$ for the zero-dimensional second-countable space $C^{\mathbb{N}} \times \mathbb{Q}$, and form the transfinite binary splitting space
$$X \subseteq B \times (\{0, 1\}^{\mathbb{R}})^{\omega_1}$$
as for the [sequence-split Erdős space](../split-iter-erdos/index.md): $(b, z) \in X$ if and only if for every finite set $F \subseteq \omega_1 \times \mathbb{R}$ and every open neighbourhood $U$ of $b$ in $B$, there exists $b' \in U$ whose image $f(b')$ avoids the recipe centres in $F$ and satisfies $\Phi_\alpha(b')(t) = z(\alpha, t)$ for all $(\alpha, t) \in F$.

## Description

Because $B = Y \times \mathbb{Q}$ is regular, Lindelöf, totally disconnected, meagre, and not $\sigma$-compact, and the projection $\pi : X \to B$ is proper and surjective, $X$ is [Hausdorff](t2.md), [regular](regular.md), [Lindelöf](lindelof.md), [separable](separable.md), [totally disconnected](totally-disconnected.md), [not of second category](second-category.md), and [not $\sigma$-compact](sigma-compact.md), with [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md). The transfinite splittings make $X$ [sequentially discrete](sequentially-discrete.md) and ensure that it [contains $\beta\mathbb{N}$](contains-beta-nat.md). Nevertheless, $X$ is [not totally separated](totally-separated.md): there is a fibre coordinate $z_0$ such that $((g(0), 0), z_0)$ and $((p, 0), z_0)$ both lie in $X$ and belong to the same clopen sets.
