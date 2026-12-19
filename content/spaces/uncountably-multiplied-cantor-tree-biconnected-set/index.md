---
name: "Uncountably multiplied Cantor tree biconnected set"
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamMultiplied.UncountablyMultipliedPlanar.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamMultiplied.UncountablyMultipliedPlanar.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamMultiplied.UncountablyMultipliedPlanar.nontrivial}
lean:
  type: TopologyByExample.LiphamMultiplied.UncountablyMultipliedPlanar
  module: TopologyByExample.Spaces.LiphamMultipliedWitnesses
forms:
  subject: "the uncountably multiplied Cantor tree biconnected set"
---
## Definition

Let $X$ be the [Cantor tree biconnected set](../cantor-tree-biconnected-set/index.md), let $D\subseteq X$ be its countable dense core, and fix a point $p\in X\setminus D$.

The space $Y$ is obtained from $X$ by replacing $p$ with a copy $p_\alpha$ for every countable ordinal $\alpha<\omega_1$. Let $\sigma_\alpha\colon X\to Y$ send $p$ to $p_\alpha$ and fix every other point. A set $U\subseteq Y$ is open if $\sigma_\alpha^{-1}(U)$ is open in $X$ for every $\alpha$.

The point $p$ is not isolated, since $X$ is a connected T₁ space with more than one point. Each $\sigma_\alpha$ is an embedding onto an open subset $X_\alpha$ of $Y$, called a *sheet*. The map $\pi\colon Y\to X$ sending every $p_\alpha$ to $p$ and fixing the other points is continuous and open. The set $X\setminus\{p\}$ is common to all sheets and dense in $Y$, and the set of copies $\{p_\alpha : \alpha<\omega_1\}$ is closed and discrete.

## Description

One point is replaced by $\aleph_1$ points, no two of which can be separated. The space is [first countable](first-countable.md), [separable](separable.md) and [biconnected](biconnected.md), with [no dispersion point](has-dispersion-point.md) and a [countable dispersion set](has-countable-dispersion-set.md). It is [not Lindelöf](lindelof.md), [not paracompact](paracompact.md) and [not Hausdorff](t2.md).
