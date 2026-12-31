---
name: Tsaban's hereditarily Lindelöf non-D-space
requires: [ch]
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.TsabanSpace.nonempty required_pos_ch
lean:
  type: TopologyByExample.TsabanSpace
  module: TopologyByExample.Spaces.TsabanDSpace
references:
  - {source: tsaban-2026-d-space, locator: "Theorem 1.1, Sections 2–3", note: "the historical CH construction in version 3; the ZFC constructions in version 4 are different"}
forms:
  subject: Tsaban's space
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md), and write $2^\beta$ for the set of points
of the Cantor cube $2^{\omega_1}$ supported below $\beta$. Fix enumerations, indexed by
$\alpha < \omega_1$, of the countably supported points $q_\alpha$ of the cube and of the countable
families $F_\alpha$ of finite tuples of countable ordinals, each point and each family occurring
cofinally often. For an $m$-tuple $s$ of countable ordinals and a pattern $b \in \{0, 1\}^m$, the
cylinder $[b, s]$ is the set of points $x$ of the cube with $x(s_i) = b_i$ for every $i < m$. By
recursion on $\alpha$, choose open sets $O_\alpha$ and points $x_\alpha$. Put
$G_\beta = \bigcap_{\gamma < \beta} O_\gamma$. The point $x_\alpha$ is $q_\alpha$ if $q_\alpha$
lies in $G_\beta \cap 2^\beta$ for some $\beta \le \alpha$, and the zero point otherwise. The set
$O_\alpha$ is $\bigcap_b \bigcup_{s \in F_\alpha} [b, s]$, the intersection over all patterns $b$
of the unions of the cylinders $[b, s]$, when $F_\alpha$ is a pairwise disjoint family of
increasing tuples of positive length below $\alpha$ containing an injective sequence of tuples
along which the earlier points converge to points already available; otherwise $O_\alpha$ is the
whole cube. Tsaban's space is the subspace $X = \{x_\alpha : \alpha < \omega_1\}$.

## Description

As a subspace of the Cantor cube, $X$ is [zero-dimensional](zero-dimensional.md) and
[Hausdorff](t2.md). Under the continuum hypothesis it is
[hereditarily Lindelöf](hereditarily-lindelof.md), hence Lindelöf and paracompact, yet it is
[not a D-space](van-douwen-d-space.md).
