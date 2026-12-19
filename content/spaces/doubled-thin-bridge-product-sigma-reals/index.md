---
name: 'Doubled thin bridge product over $\sigma(2^{\mathbb{R}})$'
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LiphamThin.DoubledThin.nontrivial
    lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.LiphamThin.DoubledThin.nontrivial"
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LiphamThin.DoubledThin.nontrivial}
lean:
  type: TopologyByExample.LiphamThin.DoubledThin
  module: TopologyByExample.Spaces.LiphamThinProductWitnesses
forms:
  subject: 'the doubled thin bridge product over $\sigma(2^{\mathbb{R}})$'
---
## Definition

Let $X$ be the
[thin bridge product over the σ-product](../thin-bridge-product-sigma-reals/index.md):
the quotient of $C \times \Sigma$, where $C$ is the
[thin bridge tree](../thin-bridge-tree/index.md), $P \subseteq C$ is its
countable set of apexes, and $\Sigma \subseteq 2^{\mathbb{R}}$ is the set of
points with finitely many nonzero coordinates, obtained by collapsing
$\{a\} \times \Sigma$ to a point for every $a \in P$. Let $D \subseteq X$ be the
countable set of these points, and fix $p \in X \setminus D$.

The space $Y$ has underlying set $X \cup \{p'\}$, where $p'$ is a new point. A
set $U \subseteq Y$ is open if $U \cap X$ is open in $X$ and, in case
$p' \in U$, there is an open neighbourhood $V$ of $p$ in $X$ with
$V \setminus \{p\} \subseteq U$. These sets form a topology.

The point $p$ is not isolated, since $X$ is a connected T₁ space with more than
one point. The two *sheets* $X$ and $X' = (X \setminus \{p\}) \cup \{p'\}$ are
open in $Y$, and each is homeomorphic to $X$. The map $\pi \colon Y \to X$ that
sends $p'$ to $p$ and fixes the other points is continuous and open, and each of
its fibres has at most two points. The sheet $X$ is dense in $Y$.

## Description

The space is [Lindelöf](lindelof.md), [paracompact](paracompact.md) and
[biconnected](biconnected.md), with [no dispersion point](has-dispersion-point.md)
and a [countable dispersion set](has-countable-dispersion-set.md). It is
[not Hausdorff](t2.md), [not first countable](first-countable.md),
[not separable](separable.md), [not σ-compact](sigma-compact.md) and
[not Baire](baire.md).
