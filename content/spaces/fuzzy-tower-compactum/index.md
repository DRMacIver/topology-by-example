---
name: The fuzzy tower compactum
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FuzzyTower.Space
  module: TopologyByExample.Spaces.FuzzyTower
references:
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Example 7.1, p. 133", note: "tower-based compacta and sequential compactness"}
forms:
  subject: the fuzzy tower compactum
---
## Definition

Fix an $\omega_1$-indexed strictly almost decreasing family $(T_\alpha)_{\alpha < \omega_1}$ of
infinite subsets of $\mathbb{N}$ (for instance, an initial $\omega_1$-segment of the tower used in
the [Franklin–Rajagopalan space](../franklin-rajagopalan-space/index.md)), so that
$T_\beta \setminus T_\alpha$ is finite and $T_\alpha \setminus T_\beta$ is infinite whenever
$\alpha < \beta < \omega_1$. For each finitely supported function $f : \mathbb{N} \to [0, 1]$,
define a point $\Phi(f) \in [0, 1]^{\mathbb{N} \sqcup \omega_1}$ by
$$
\Phi(f)(n) = f(n) \quad (n \in \mathbb{N}), \qquad
\Phi(f)(\alpha) = \sup_{n \in T_\alpha} f(n) \quad (\alpha < \omega_1).
$$
The **fuzzy tower compactum** $X$ is the closure of $\{\Phi(f) : f \text{ finitely supported}\}$
in the product cube $[0, 1]^{\mathbb{N} \sqcup \omega_1}$.

## Description

As a closed subspace of $[0, 1]^{\mathbb{N} \sqcup \omega_1}$, $X$ is [compact](compact.md) and
[Hausdorff](t2.md). Rational-valued finitely supported functions form a countable dense subset, so
$X$ is [separable](separable.md). Because pointwise maxima and the coordinatewise homotopy
$(x, y, t) \mapsto \max(x, \max(0, y - t))$ commute with finite suprema over each $T_\alpha$, the
closure $X$ is both [arc connected](arc-connected.md) and
[locally arc connected](locally-arc-connected.md). The indicator points of initial segments
$[0, \alpha)$ ($\alpha \le \omega_1$) lie in $X$ and witness that $X$ fails
[countable tightness](countable-tightness.md); their scalar multiples embed
$[1, \omega_1] \times [\tfrac{1}{2}, 1]$ into $X$, showing that $X$ is
[not completely normal](completely-normal.md). Finally, for any fixed base coordinates
$b : \mathbb{N} \to [0, 1]$, the excess of $x(\alpha)$ above $\sup_{n \in T_\alpha} b(n)$ is
antitone in $\alpha < \omega_1$, which implies both that $X$ has
[cardinality continuum](cardinality-c.md) and that $X$ is
[sequentially compact](sequentially-compact.md).
