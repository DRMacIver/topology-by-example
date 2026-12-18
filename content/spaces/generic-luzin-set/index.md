---
name: Generic Luzin set
cross_ids:
  pi-base: S000148
construction: base
requires: [ch]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: TopologyByExample.GenericLuzinSpace.nonempty required_pos_ch}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: TopologyByExample.GenericLuzinSpace.nontrivial required_pos_ch}
lean:
  type: TopologyByExample.GenericLuzinSpace
  module: TopologyByExample.Spaces.GenericLuzinSelection
references:
  - {source: pi-base, locator: S000148}
  - {source: just-miller-scheepers-szeptycki-1995, locator: "Theorem 2.12, pp. 14–15"}
forms:
  subject: the generic Luzin set
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). A family $\mathcal{U}$ of subsets of $\mathbb{R}$ is an *$\omega$-cover* of a set $S \subseteq \mathbb{R}$ if every finite subset of $S$ is contained in some member of $\mathcal{U}$.

Because $\mathbb{R}$ is second countable, there are $\mathfrak{c}$ open subsets of $\mathbb{R}$, hence at most $\mathfrak{c}$ closed subsets and $\mathfrak{c}^{\aleph_0} = \mathfrak{c}$ double sequences of open subsets of $\mathbb{R}$. Under the continuum hypothesis $\mathfrak{c} = \aleph_1$, so we may enumerate all closed nowhere-dense subsets of $\mathbb{R}$ as $(F_\alpha)_{\alpha < \omega_1}$, and enumerate all sequences $\mathcal{V}_\alpha = (\mathcal{V}_{\alpha, n})_{n \in \mathbb{N}}$ of indexed countable families $\mathcal{V}_{\alpha, n} = (V_{\alpha, n, k})_{k \in \mathbb{N}}$ of open subsets of $\mathbb{R}$ as $(\mathcal{V}_\alpha)_{\alpha < \omega_1}$.

Start with the countable dense set $D = \mathbb{Q} \subseteq \mathbb{R}$. By transfinite recursion on $\alpha < \omega_1$, construct a point $x_\alpha \in \mathbb{R}$ and a sequence $\mathcal{U}_\alpha = (U_{\alpha, n})_{n \in \mathbb{N}}$ of open subsets of $\mathbb{R}$, writing $H_\alpha = D \cup \{x_\beta : \beta < \alpha\}$:
1. If every family $\mathcal{V}_{\alpha, n}$ ($n \in \mathbb{N}$) is an $\omega$-cover of $H_\alpha$, select indices $k(n) \in \mathbb{N}$ so that $\mathcal{U}_\alpha = (V_{\alpha, n, k(n)})_{n \in \mathbb{N}}$ is an $\omega$-cover of $H_\alpha$. Otherwise set $U_{\alpha, n} = \mathbb{R}$ for every $n \in \mathbb{N}$.
2. Choose $x_\alpha \in \mathbb{R}$ outside $H_\alpha \cup \bigcup_{\beta \le \alpha} F_\beta$ so that every $\mathcal{U}_\beta$ ($\beta \le \alpha$) remains an $\omega$-cover of $H_\alpha \cup \{x_\alpha\}$.

The existence of these choices at every stage is established in the [construction result](results/construction.md) via the Baire category theorem. The **generic Luzin set** is
$$H = D \cup \{x_\alpha : \alpha < \omega_1\},$$
equipped with the subspace topology inherited from $\mathbb{R}$.

## Description

Under the [continuum hypothesis](../../axioms/ch.md), $H$ is a [Luzin subset of $\mathbb{R}$](results/construction.md) — uncountable, yet meeting every meagre subset of $\mathbb{R}$ in a countable set — and satisfies a [diagonal selection property for open $\omega$-covers](results/selection.md). It is [metrizable](metrizable.md), [second countable](second-countable.md), [zero-dimensional](zero-dimensional.md), and of [cardinality $\mathfrak{c}$](cardinality-c.md). It is [of second category](second-category.md), while [every compact subset of $H$ is countable](results/compact-subsets.md), so it is [not σ-compact](sigma-compact.md) and [not completely metrizable](completely-metrizable.md).
