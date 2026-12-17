---
name: The meagre Peng–Wu vector space
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.PengWuVec.Meagre
  module: TopologyByExample.Spaces.PengWuVec
references:
  - {source: peng-wu-2018-lindelof-group, locator: "Definitions 2–8 and 10–11, pp. 218–220 and 226"}
forms:
  subject: the meagre Peng–Wu vector space
---
## Definition

Let $V \subseteq \mathbb{R}^{\omega_1}$ be the real linear span of the generators
$(w_\beta)_{\beta < \omega_1}$ of the [Peng–Wu group](../peng-wu-group/index.md),
endowed with the subspace topology inherited from the product topology on
$\mathbb{R}^{\omega_1}$. Let $c_{00} \subseteq \mathbb{R}^{\mathbb{N}}$ be the subspace of
eventually zero real sequences with the product topology. The **meagre Peng–Wu vector space**
is the product
$$
X = V \times \mathbb{R}^{\mathbb{N}} \times c_{00}.
$$

## Description

As a product of real topological vector spaces, $X$ is an
[arc connected](arc-connected.md), [locally arc connected](locally-arc-connected.md),
Hausdorff topological group. The oscillation and rational-independence properties of the
Peng–Wu generators extend from integer combinations to real linear combinations, making $V$,
and hence its product $X$ with the second countable factor $\mathbb{R}^{\mathbb{N}} \times c_{00}$,
[hereditarily Lindelöf](hereditarily-lindelof.md) and [Fréchet–Urysohn](frechet-urysohn.md).
Because every point of $V$ has bounded support below $\omega_1$ while the generators have
arbitrarily large support, $X$ is [not separable](separable.md) and has
[cardinality continuum](cardinality-c.md). The factors $\mathbb{R}^{\mathbb{N}}$ and $c_{00}$
ensure that $X$ is [meagre](second-category.md), [not $\sigma$-compact](sigma-compact.md),
and has [no countable dispersion set](has-countable-dispersion-set.md).
